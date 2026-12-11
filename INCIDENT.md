## Incident 1: Incorrect uptime

File: linkwatch.py

Symptom: The uptime percentage was displayed incorrectly. For example, 10 devices up out of 10 returned 1.0 instead of 100.0.

Cause: The calculation divided the number of devices that were up by the total number of devices but did not multiply the result by 100.

Fix: Changed the calculation to round((up / total) * 100, 1).

Prevent: Write unit tests for normal percentages, rounding, and zero devices.




## Incident 2: JSON keys not sorted

File: linkwatch.py

Symptom: JSON output did not have its keys in alphabetical order.

Cause: The json.dumps() function was used without enabling key sorting.

Fix: Added sort_keys=True to json.dumps().

Prevent: Test JSON output to confirm that keys are consistently sorted.




## Incident 3: Dockerfile seed declared too late

File: Dockerfile

Symptom: The Docker image could have an incorrect or empty seed label.

Cause: The SEED build argument was referenced in a LABEL instruction before it was declared.

Fix: Moved ARG SEED=34 above the LABEL instruction that uses it.

Prevent: Declare Docker build arguments before using them in Dockerfile instructions.




## Incident 4: Incorrect docker port formats

File: compose.yaml

Symptom: The Compose configuration did not use the expected list format for its port mapping.

Cause: The ports setting was written as a single string instead of a YAML list.

Fix: Changed the configuration to use:

ports:
- "8834:8834"

Prevent: Validate Docker Compose YAML files before deploying containers.




## Incident 5: Incorrect pytest name

File: .github/workflows/ci/yml

Symptom: The GitHub Actions workflow could fail while installing the testing package.

Cause: The workflow attempted to install pytests, which is not the correct package name.

Fix: Changed pip install pytests to pip install pytest.

Prevent: Verify package names before adding them to automated installation commands.



## Incident 6: Jenkins installs Pytest outside virtual environment

File: Jenkinsfile

Symptom: Jenkins could fail to find pytest when running the automated tests.

Cause: The installation command used pip install -q pytest instead of explicitly using the virtual environment's Python interpreter.

Fix: Changed the installation command to .venv/bin/python -m pip install -q pytest.

Prevent: Install and run dependencies using the same virtual environment.




## Incident 7: Incorrect ansible output path

File: ansible/site.yml

Symptom: Ansible could repeatedly start the Linkwatch server when the playbook was run again.

Cause: The shell command created linkwatch.out inside app_dir, but the creates option checked /tmp/linkwatch.out.

Fix: Changed the path to {{ app_dir }}/linkwatch.out.

Prevent: Ensure Ansible checks the same file path where a command creates its output.




## Incident 8: Docker image missing app data

File: Dockerfile

Symptom: The application could not find its network log file when running inside the Docker container.

Cause: The Dockerfile copied linkwatch.py and server.py but did not copy the data directory.

Fix: Added COPY data/ ./data/ to copy the application log files into the image.

Prevent: Verify that all required application files and directories are included when building a Docker image.
