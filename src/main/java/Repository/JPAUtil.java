package Repository;

import jakarta.persistence.*;

public class JPAUtil {
    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("wpsPU");
    public static EntityManager getEntityManager() {
        return emf.createEntityManager();
    }
}
