package com.devpro.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.devpro.model.ProductHighlight;
import com.devpro.model.ProductHighlight.HighlightType;
import com.devpro.repository.ProductHighlightRepository;

@Service
public class ProductHighlightService {
    @Autowired
    private ProductHighlightRepository repository;

    public List<ProductHighlight> getHighlightsByType(HighlightType type) {
        return repository.findByHighlightTypeOrderByDisplayOrderAsc(type);
    }

    public void saveHighlight(ProductHighlight highlight) {
        repository.save(highlight);
    }

    public void deleteHighlight(int id) {
        repository.deleteById(id);
    }
    public List<ProductHighlight> getHotDeals() {
        return repository.findByHighlightTypeOrderByDisplayOrderAsc(HighlightType.HOT_DEAL);
    }

    public List<ProductHighlight> getBestSellers() {
        return repository.findByHighlightTypeOrderByDisplayOrderAsc(HighlightType.BEST_SELLER);
    }

    public List<ProductHighlight> getTopRated() {
        return repository.findByHighlightTypeOrderByDisplayOrderAsc(HighlightType.TOP_RATED);
    }

    public List<ProductHighlight> getTopCategories() {
        return repository.findByHighlightTypeOrderByDisplayOrderAsc(HighlightType.TOP_CATEGORY);
    }

	public Object getFeaturedProducts() {
		 return repository.findByHighlightTypeOrderByDisplayOrderAsc(HighlightType.FEATURED);
	}
	
	public Object getRelatedProducts() {
		 return repository.findByHighlightTypeOrderByDisplayOrderAsc(HighlightType.RELATED);
	}


	public Optional<ProductHighlight> getById(int id) {
		return repository.findById(id);
	}
}
