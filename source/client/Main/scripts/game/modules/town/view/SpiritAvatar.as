package game.modules.town.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.utils.getDefinitionByName;
   import game.model.player.PlayerInfo;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISprite;
   
   public class SpiritAvatar extends UISprite
   {
      
      private static var className:String = "train.map.player.SpiritRole";
      
      public var body:Object;
      
      private var info:PlayerInfo;
      
      public function SpiritAvatar()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.info = new PlayerInfo();
         this.info.name = "";
      }
      
      public function init(param1:int = 10) : void
      {
         var _loc2_:Class = getDefinitionByName(className) as Class;
         this.body = new _loc2_();
         this.body.addEventListener(NoticeConst.SPIRIT_ROLE_UPDATE_NAME_Y,this.updateYHandler);
         this.body.info = this.info;
         addChild(this.body as DisplayObject);
         this.body.x = 33;
         this.body.initSpirit(param1);
      }
      
      override public function dispose() : void
      {
         if(!this.body)
         {
            return;
         }
         this.parent && this.parent.removeChild(this);
         this.body.removeEventListener(NoticeConst.SPIRIT_ROLE_UPDATE_NAME_Y,this.updateYHandler);
         this.body.dispose();
         this.body = null;
      }
      
      private function updateYHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(param1);
      }
   }
}

