package game.modules.town.view
{
   import flash.display.DisplayObject;
   import flash.utils.getDefinitionByName;
   import game.model.player.PlayerInfo;
   import mmo.ui.control.UISprite;
   
   public class HeroAvatar extends UISprite
   {
      
      private static var className:String = "train.map.player.HeroRole";
      
      private var body:Object;
      
      private var info:PlayerInfo;
      
      public function HeroAvatar()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.info = new PlayerInfo();
         this.info.name = "";
      }
      
      public function init(param1:int, param2:String = "", param3:Array = null, param4:int = -1) : void
      {
         var _loc5_:Class = getDefinitionByName(className) as Class;
         this.body = new _loc5_();
         this.body.info = this.info;
         this.info.name = param2;
         addChild(this.body as DisplayObject);
         this.body.initRole(param1,param4,param3);
      }
      
      public function set dir(param1:int) : void
      {
         this.body.setDir(param1);
      }
      
      override public function dispose() : void
      {
         if(!this.body)
         {
            return;
         }
         this.parent && this.parent.removeChild(this);
         this.body.dispose();
         this.body = null;
      }
   }
}

