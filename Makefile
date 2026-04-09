.PHONY: install_node
install_node:
	uv add nodeenv # Add the package which enables Node to be installed in the Python VENV
	yes | nodeenv -p # Install node within the Python VENV while answering yes to any prompt
	node -v # Verify that it was installed 
