import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/community/domain/domain.dart';

part 'community_provider.g.dart';

const _source = 'assets/community';

const List<CommunityPost> mockCommunityPosts = [
  CommunityPost(
    id: 'post1',
    authorName: 'AmanteDeLasPlantas24',
    authorAvatar: '🌺',
    timeAgo: 'Mira',
    contentText: '¿Mi monstera tiene hongos? Consejos pf, estoy estresada',
    imageUrl: '$_source/hongos.jpeg',
    likesCount: 10,
    commentsCount: 4,
    sharesCount: 4,
  ),
  CommunityPost(
    id: 'post2',
    authorName: 'EstudianteVerde',
    authorAvatar: '🌱',
    timeAgo: 'Hace 2h',
    contentText: '¡Logré salvarla! ¡Gracias comunidad! Mi pothos sobrevivió 🎉',
    likesCount: 34,
    commentsCount: 12,
    sharesCount: 7,
  ),
  CommunityPost(
    id: 'post4',
    authorName: 'PlantaMama',
    authorAvatar: '🌸',
    timeAgo: 'Ayer',
    contentText:
        'Mi orquídea floreció por segunda vez este año!! No puedo creerlo 🌸✨',
    imageUrl: '$_source/florecida.jpeg',
    likesCount: 89,
    commentsCount: 21,
    sharesCount: 12,
  ),
  CommunityPost(
    id: 'post3',
    authorName: 'JardineroUrbano',
    authorAvatar: '🌿',
    timeAgo: 'Hace 5h',
    contentText:
        'Tip del día: el agua de arroz sin sal es un excelente fertilizante natural 💧',
    likesCount: 56,
    commentsCount: 8,
    sharesCount: 15,
  ),
];

@riverpod
List<CommunityPost> communityPosts(Ref ref) {
  return mockCommunityPosts;
}
