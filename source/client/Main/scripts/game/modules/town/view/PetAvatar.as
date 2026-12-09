package game.modules.town.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.utils.getDefinitionByName;
   import game.model.player.PlayerInfo;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISprite;
   
   public class PetAvatar extends UISprite
   {
      
      private static var className:String = "train.map.player.PetRole";
      
      public var body:Object;
      
      private var info:PlayerInfo;
      
      public function PetAvatar()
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
         this.body.addEventListener(NoticeConst.PET_ROLE_UPDATE_NAME_Y,this.updateYHandler);
         this.body.info = this.info;
         addChild(this.body as DisplayObject);
         this.body.initPet(param1);
      }
      
      override public function dispose() : void
      {
         if(!this.body)
         {
            return;
         }
         this.parent && this.parent.removeChild(this);
         this.body.removeEventListener(NoticeConst.PET_ROLE_UPDATE_NAME_Y,this.updateYHandler);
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

