package Repository;

import Model.Video;
import jakarta.persistence.*;
import java.util.List;

public class VideoRepository {
    public void create(Video video) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(video);
        em.getTransaction().commit();
        em.close();
    }

    public Video find(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        Video v = em.find(Video.class, id);
        em.close();
        return v;
    }

    public List<Video> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        List<Video> list = em.createQuery("SELECT v FROM Video v", Video.class).getResultList();
        em.close();
        return list;
    }

    public List<Video> search(String keyword) {
        EntityManager em = JPAUtil.getEntityManager();
        List<Video> list = em.createQuery(
            "SELECT v FROM Video v WHERE v.title LIKE :kw OR v.description LIKE :kw", Video.class)
            .setParameter("kw", "%" + keyword + "%").getResultList();
        em.close();
        return list;
    }

    public void update(Video video) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.merge(video);
        em.getTransaction().commit();
        em.close();
    }

    public void delete(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        Video v = em.find(Video.class, id);
        if (v != null) em.remove(v);
        em.getTransaction().commit();
        em.close();
    }
}
