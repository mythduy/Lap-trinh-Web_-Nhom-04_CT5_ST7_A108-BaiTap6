package Repository;

import Model.Category;
import jakarta.persistence.*;
import java.util.List;

public class CategoryRepository {
    public List<Category> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        List<Category> list = em.createQuery("SELECT c FROM Category c", Category.class).getResultList();
        em.close();
        return list;
    }

    public List<Category> findByUserId(int userid) {
        EntityManager em = JPAUtil.getEntityManager();
        List<Category> list = em.createQuery("SELECT c FROM Category c WHERE c.userid = :uid", Category.class)
            .setParameter("uid", userid).getResultList();
        em.close();
        return list;
    }

    public Category find(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        Category c = em.find(Category.class, id);
        em.close();
        return c;
    }

    public boolean addCategory(Category category) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(category);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            em.getTransaction().rollback();
            e.printStackTrace();
            return false;
        } finally {
            em.close();
        }
    }

    public boolean updateCategory(Category category) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(category);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            em.getTransaction().rollback();
            e.printStackTrace();
            return false;
        } finally {
            em.close();
        }
    }

    public boolean deleteCategory(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Category c = em.find(Category.class, id);
            if (c != null) em.remove(c);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            em.getTransaction().rollback();
            e.printStackTrace();
            return false;
        } finally {
            em.close();
        }
    }
}
