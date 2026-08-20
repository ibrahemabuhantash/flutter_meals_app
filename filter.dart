enum Filter {
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}

const defaultFilters = <Filter, bool>{
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};
