package Repository;

import Model.User;
import jakarta.persistence.*;
import java.util.List;

public class UserRepository {
    public void create(User user) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(user);
        em.getTransaction().commit();
        em.close();
    }

    public User find(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        User u = em.find(User.class, id);
        em.close();
        return u;
    }

    public List<User> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        List<User> list = em.createQuery("SELECT u FROM User u", User.class).getResultList();
        em.close();
        return list;
    }

    public List<User> search(String keyword) {
        EntityManager em = JPAUtil.getEntityManager();
        List<User> list = em.createQuery(
            "SELECT u FROM User u WHERE u.username LIKE :kw OR u.email LIKE :kw", User.class)
            .setParameter("kw", "%" + keyword + "%").getResultList();
        em.close();
        return list;
    }

    public void update(User user) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.merge(user);
        em.getTransaction().commit();
        em.close();
    }

    public void delete(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        User u = em.find(User.class, id);
        if (u != null) em.remove(u);
        em.getTransaction().commit();
        em.close();
    }
}
