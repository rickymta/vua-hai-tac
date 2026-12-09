package gameData
{
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   
   public class NPCHeroData
   {
      
      public var npcHero:HeroData;
      
      public var selected:Boolean;
      
      public var skill:uint;
      
      public function NPCHeroData()
      {
         super();
      }
      
      public function ini(param1:uint) : void
      {
         var _loc2_:Object = {};
         _loc2_.htid = param1;
         _loc2_.hid = param1;
         this.npcHero = new HeroData(_loc2_);
         this.npcHero.name = HeroDataUtil.indexHeroNameBytid(_loc2_.htid);
         this.npcHero.level = HeroDataUtil.indexHeroLevel(_loc2_.htid);
      }
   }
}

