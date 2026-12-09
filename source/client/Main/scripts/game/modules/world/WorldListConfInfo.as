package game.modules.world
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   
   public class WorldListConfInfo
   {
      
      public var clName:String;
      
      public var clbgName:String;
      
      public function WorldListConfInfo()
      {
         super();
      }
      
      public function newBgMc() : MovieClip
      {
         return AssetManager.getMc(this.clbgName);
      }
      
      public function newResListMc() : MovieClip
      {
         return AssetManager.getMc(this.clName);
      }
   }
}

