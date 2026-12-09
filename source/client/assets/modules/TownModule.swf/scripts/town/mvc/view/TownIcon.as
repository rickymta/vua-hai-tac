package town.mvc.view
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.modules.task.autoway.MapLine;
   import game.modules.task.enum.NpcTaskState;
   import game.modules.task.model.TaskStateUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.TransFormLib;
   import mmo.ui.control.UISprite;
   
   public class TownIcon extends UISprite
   {
      
      public var id:String;
      
      public var type:int;
      
      private var body:Bitmap;
      
      private var hero:TownIcon;
      
      public var tx:int;
      
      public var ty:int;
      
      private var taskState:int;
      
      private var headImg:Bitmap = new Bitmap();
      
      public function TownIcon()
      {
         super();
         this.body = new Bitmap();
         addChild(this.body);
         this.body.visible = false;
         this.mouseChildren = false;
         this.addEventListener(MouseEvent.CLICK,this.clickHandler);
         this.addEventListener(MouseEvent.ROLL_OUT,this.rollOutEvent);
         this.addEventListener(MouseEvent.ROLL_OVER,this.rollOverEvent);
      }
      
      private function rollOutEvent(param1:MouseEvent) : void
      {
         this.transform.colorTransform = TransFormLib.normal;
      }
      
      private function rollOverEvent(param1:MouseEvent) : void
      {
         this.transform.colorTransform = TransFormLib.light;
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         switch(this.type)
         {
            case TownIconType.hero:
               break;
            case TownIconType.npc:
               AppFacade.instance.sendNotification(NoticeConst.TOWN_FIND_NPC,{
                  "id":this.id,
                  "showAuto":true
               });
               break;
            case TownIconType.teleport:
               MapLine.instance.targetData = null;
               AppFacade.instance.sendNotification(NoticeConst.TOWN_FIND_TELEPORT,{
                  "id":int(this.id.replace("tel","")),
                  "showAuto":true
               });
         }
      }
      
      public function updateHeader() : void
      {
         var _loc1_:int = int(TaskStateUtil.getNpcTaskState(int(this.id)));
         if(_loc1_ == this.taskState)
         {
            return;
         }
         this.taskState = _loc1_;
         switch(this.taskState)
         {
            case NpcTaskState.canAccept:
               this.headImg.bitmapData = AssetManager.getImgData("taskHeader_accept");
               addChild(this.headImg);
               this.headImg.x = (this.headImg.width >> 1) * -1;
               break;
            case NpcTaskState.execute:
               this.headImg.bitmapData = AssetManager.getImgData("taskHeader_execute");
               addChild(this.headImg);
               this.headImg.x = (this.headImg.width >> 1) * -1;
               break;
            case NpcTaskState.noAccept:
               this.headImg.bitmapData = AssetManager.getImgData("taskHeader_execute");
               addChild(this.headImg);
               this.headImg.x = (this.headImg.width >> 1) * -1;
               break;
            case NpcTaskState.finish:
               this.headImg.bitmapData = AssetManager.getImgData("taskHeader_finish");
               addChild(this.headImg);
               this.headImg.x = (this.headImg.width >> 1) * -1;
               break;
            case NpcTaskState.none:
               this.headImg.parent && this.headImg.parent.removeChild(this.headImg);
         }
      }
      
      public function set tips(param1:String) : void
      {
         this.setToolTip(param1);
      }
      
      public function set bodySkin(param1:BitmapData) : void
      {
         this.body.bitmapData = param1;
         this.body.x = (this.body.width >> 1) * -1;
         switch(this.type)
         {
            case TownIconType.hero:
            case TownIconType.npc:
               this.body.y = -18;
               this.headImg.y = this.body.y - 14;
               break;
            case TownIconType.teleport:
               this.body.y = this.body.height >> 1;
         }
      }
      
      override public function dispose() : void
      {
         this.body.bitmapData = null;
         this.headImg.bitmapData = null;
         super.dispose();
      }
   }
}

