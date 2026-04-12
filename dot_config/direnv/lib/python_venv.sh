layout_python_venv() {
  local python_version=$1
  if [[ -z $python_version ]]; then
    # Check for a .python-version-default file
    if [[ $(test -e .python-version-default) ]]; then
      echo "No python version specified"
      return 1
    fi
    python_version=$(cat .python-version-default)
  fi
  # If you want to use a different python version after the .venv has been created you will need to delete the existing .venv
  test -d .venv || uv venv --python $python_version
  export VIRTUAL_ENV=$PWD/.venv
  source .venv/bin/activate
}
