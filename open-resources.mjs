export const resources=[
  {
    "id": "principles-economics-3e",
    "title": "Principles of Economics 3e",
    "subject": "Economics",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/principles-economics-3e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "college-algebra-2e",
    "title": "College Algebra 2e",
    "subject": "Mathematics",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/college-algebra-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "introductory-statistics-2e",
    "title": "Introductory Statistics 2e",
    "subject": "Mathematics",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/introductory-statistics-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "prealgebra-2e",
    "title": "Prealgebra 2e",
    "subject": "Mathematics",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/prealgebra-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "biology-2e",
    "title": "Biology 2e",
    "subject": "Science",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/biology-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "chemistry-2e",
    "title": "Chemistry 2e",
    "subject": "Science",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/chemistry-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "college-physics-2e",
    "title": "College Physics 2e",
    "subject": "Science",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/college-physics-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "psychology-2e",
    "title": "Psychology 2e",
    "subject": "Social science",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/psychology-2e",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "introduction-computer-science",
    "title": "Introduction to Computer Science",
    "subject": "Technology",
    "provider": "OpenStax",
    "url": "https://openstax.org/details/books/introduction-computer-science",
    "kind": "Textbook",
    "rights": "Publisher-hosted link; check edition-specific license and asset exceptions before importing."
  },
  {
    "id": "collection-0",
    "title": "Open Textbook Library",
    "subject": "All subjects",
    "provider": "University of Minnesota / Open Education Network",
    "url": "https://open.umn.edu/opentextbooks/",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  },
  {
    "id": "collection-1",
    "title": "OpenStax college collection",
    "subject": "All subjects",
    "provider": "OpenStax",
    "url": "https://openstax.org/higher-education",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  },
  {
    "id": "collection-2",
    "title": "OpenStax career and technical education",
    "subject": "Career skills",
    "provider": "OpenStax",
    "url": "https://openstax.org/k12/cte",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  },
  {
    "id": "collection-3",
    "title": "OpenStax high school mathematics",
    "subject": "Mathematics",
    "provider": "OpenStax",
    "url": "https://openstax.org/k12/math",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  },
  {
    "id": "collection-4",
    "title": "OpenStax high school science",
    "subject": "Science",
    "provider": "OpenStax",
    "url": "https://openstax.org/k12/science",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  },
  {
    "id": "collection-5",
    "title": "OpenOKState OER guide",
    "subject": "All subjects",
    "provider": "Oklahoma State University",
    "url": "https://info.library.okstate.edu/open",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  },
  {
    "id": "collection-6",
    "title": "Project Gutenberg",
    "subject": "Literature",
    "provider": "Project Gutenberg",
    "url": "https://www.gutenberg.org/",
    "kind": "Collection",
    "rights": "External collection; verify rights for individual works before copying or adapting."
  }
];
export function findResources(query='',subject='all',kind='all'){const terms=query.toLowerCase().trim().split(/\s+/).filter(Boolean);return resources.filter(r=>(subject==='all'||r.subject===subject)&&(kind==='all'||r.kind===kind)&&terms.every(t=>(r.title+' '+r.subject+' '+r.provider).toLowerCase().includes(t)))}
