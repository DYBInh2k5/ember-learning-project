import { pageTitle } from 'ember-page-title';
import TodoList from '../components/todo-list';
import NavBar from '../components/nav-bar';

<template>
  {{pageTitle "Ứng Dụng Todo - EmberJS"}}

  <NavBar />

  <div class='container'>
    <TodoList />
  </div>

  {{outlet}}
</template>
