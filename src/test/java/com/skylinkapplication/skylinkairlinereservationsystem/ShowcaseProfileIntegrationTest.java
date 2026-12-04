package com.skylinkapplication.skylinkairlinereservationsystem;

import com.skylinkapplication.skylinkairlinereservationsystem.repository.FlightRepository;
import com.skylinkapplication.skylinkairlinereservationsystem.repository.PromotionRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

import javax.sql.DataSource;
import java.util.Date;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("showcase")
class ShowcaseProfileIntegrationTest {
    @Autowired MockMvc mvc;
    @Autowired DataSource dataSource;
    @Autowired FlightRepository flights;
    @Autowired PromotionRepository promotions;

    @Test
    void showcaseSeedIsRepeatSafeAndFlightsRemainInTheFuture() {
        assertEquals(8, flights.count());
        assertEquals(3, promotions.count());
        assertTrue(flights.findAll().stream().allMatch(flight -> flight.getDepartureDate().after(new Date())));
        new ResourceDatabasePopulator(new ClassPathResource("showcase-data.sql")).execute(dataSource);
        assertEquals(8, flights.count());
        assertEquals(3, promotions.count());
    }

    @Test
    void publicShowcaseRendersWhileBookingStillRequiresAuthentication() throws Exception {
        mvc.perform(get("/"))
                .andExpect(status().isOk())
                .andExpect(content().string(org.hamcrest.Matchers.containsString("Your Journey")))
                .andExpect(content().string(org.hamcrest.Matchers.containsString("sl-site-nav")))
                .andExpect(content().string(org.hamcrest.Matchers.containsString("sl-site-footer")))
                .andExpect(content().string(org.hamcrest.Matchers.containsString("sl-destination-singapore")));
        mvc.perform(get("/deals"))
                .andExpect(status().isOk())
                .andExpect(content().string(org.hamcrest.Matchers.containsString("sl-site-nav")))
                .andExpect(content().string(org.hamcrest.Matchers.containsString("sl-site-footer")))
                .andExpect(content().string(org.hamcrest.Matchers.containsString("sl-deals-grid")));
        mvc.perform(get("/media/skylink-hero.mp4")).andExpect(status().isOk()).andExpect(content().contentType("video/mp4"));
        mvc.perform(get("/api/booking/page").param("flightId", "9101")).andExpect(status().is3xxRedirection());
    }

    @Test
    void seatPreviewIsClearlyMarkedAsIllustrativeInDisposableShowcase() throws Exception {
        mvc.perform(get("/api/booking/page").param("flightId", "9101").with(user("showcase.traveler")))
                .andExpect(status().isOk())
                .andExpect(content().string(org.hamcrest.Matchers.containsString("Interactive H2 preview only")))
                .andExpect(content().string(org.hamcrest.Matchers.containsString("not saved, held, or reserved")));
    }
}
