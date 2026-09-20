This repository hosts vhidvz's own Helm charts — `airflow` and `mlops` — for Kubernetes clusters
(the Wenex platform's charts live in `wenex-org/charts`).

## Getting Started

1. Clone the repository.
2. Place your Helm charts in the designated directory.
3. Update the Helm repository index using:

```sh
helm package airflow && helm package mlops && helm repo index .
```

## Contributing

Contributions are welcome! Please open an issue or submit a pull request if you have suggestions or improvements.
