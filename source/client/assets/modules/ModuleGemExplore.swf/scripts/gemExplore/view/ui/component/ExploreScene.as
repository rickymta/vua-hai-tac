package gemExplore.view.ui.component
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class ExploreScene extends UISprite
   {
      
      public var id:int;
      
      public var sceneImg:Icon;
      
      public var sceneSwf:MovieClip;
      
      public var arrow:UISkin;
      
      public var sceneName:String;
      
      public var spend:int;
      
      public function ExploreScene()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("notOpenScene");
         this.addChild(_loc1_);
         this.sceneImg = new Icon();
         this.sceneImg.filters = [FilterLib.enbaleFilter];
         this.sceneSwf = AssetManager.getMc("RingLight80");
         this.sceneSwf.scaleX = 0.95;
         this.sceneSwf.scaleY = 0.95;
         this.sceneSwf.x = 39;
         this.sceneSwf.y = 38;
         this.sceneSwf.mouseEnabled = false;
         this.sceneSwf.gotoAndStop(1);
         this.arrow = UIManager.getUISkin("arrow");
         this.arrow.x = _loc1_.width + 16;
         this.arrow.y = 20;
         this.addChild(this.arrow);
      }
      
      public function setData(param1:String, param2:String, param3:int) : void
      {
         this.sceneImg.setData(param1);
         this.sceneImg.filters = [FilterLib.enbaleFilter];
         this.addChild(this.sceneImg);
         this.sceneName = param2 ? param2 : "";
         this.spend = param3;
      }
      
      public function removeData(param1:Boolean) : void
      {
         this.sceneImg.parent && this.sceneImg.parent.removeChild(this.sceneImg);
         this.sceneSwf.parent && this.sceneSwf.parent.removeChild(this.sceneSwf);
      }
   }
}

