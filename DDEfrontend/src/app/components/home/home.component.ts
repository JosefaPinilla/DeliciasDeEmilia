import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-home',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './home.component.html',
  styleUrls: ['./home.component.css']
})
export class HomeComponent {
  currentIndex = 0;

  slides = [
    {
      img: 'assets/home/linda.png',
      alt: 'Pastel rosa',
      title: 'Delicias de Emilia',
      text: 'Deliciosos pasteles para cada ocasión',
      btnText: 'Ver Cartas'
    },
    {
      img: 'assets/home/cupcake.png',
      alt: 'Cupcake zanahoria',
      title: 'Delicias de Emilia',
      text: 'Cupcakes y postres artesanales',
      btnText: 'Contáctanos'
    },
    {
      img: 'assets/home/peque.png',
      alt: 'Galletas decoradas',
      title: 'Delicias de Emilia',
      text: 'Hecho con amor y pasión',
      btnText: 'Sobre Nosotros'
    }
  ];

  prev() {
    this.currentIndex = (this.currentIndex - 1 + this.slides.length) % this.slides.length;
  }

  next() {
    this.currentIndex = (this.currentIndex + 1) % this.slides.length;
  }
}
