package RestaurantProject;

import RestaurantProject.service.RestaurantService;
import RestaurantProject.model.Restaurant;
import java.util.List;

public class Main {

  public static void main(String[] args) {
        System.out.println("Welcome to the Restaurant Management System");

        // Fetch and display all restaurants
        try {
            List<Restaurant> restaurants = RestaurantService.getRestaurants();
            for (Restaurant restaurant : restaurants) {
                System.out.println(restaurant.getName() + " - " + restaurant.getLocation());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
