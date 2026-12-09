package train.map
{
   import train.map.player.HeroRole;
   
   public interface IFollower
   {
      
      function addFollower(param1:HeroRole) : void;
      
      function delFollower(param1:HeroRole) : void;
      
      function noticeFollow() : void;
      
      function startFollow(param1:HeroRole) : void;
      
      function onTargetMove() : void;
      
      function overFollow() : void;
   }
}

