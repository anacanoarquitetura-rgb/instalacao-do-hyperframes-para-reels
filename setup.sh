#!/bin/bash
npm i -g hyperframes || true
claude plugin marketplace add anthropics/claude-plugins-official || true
claude plugin install hyperframes@claude-plugins-official || true
