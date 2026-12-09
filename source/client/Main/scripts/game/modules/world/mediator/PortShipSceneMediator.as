package game.modules.world.mediator
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.world.model.ShipInfo;
   import game.modules.world.view.PortShipScene;
   import game.modules.world.view.com.AreaPage;
   import game.modules.world.view.com.TitlePanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.filter.TransFormLib;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class PortShipSceneMediator extends PirateMediator
   {
      
      public static const NAME:String = "PortShipSceneMediator";
      
      public var _view:PortShipScene;
      
      public function PortShipSceneMediator(param1:String = null, param2:Object = null)
      {
         var i:int;
         var itemmc:MovieClip = null;
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         this._view = viewComponent as PortShipScene;
         this._view.areaPage.addEventListener(AreaPage.event_pageChange,this.pageChange);
         this._view.titlePanel.addEventListener(TitlePanel.event_clickGotoArea,this.goRes);
         this._view.titlePanel.goButton.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23);
         i = 0;
         while(i < this._view.resList.numChildren)
         {
            itemmc = this._view.resList.getChildAt(i) as MovieClip;
            itemmc.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
            itemmc.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            itemmc.addEventListener(MouseEvent.CLICK,this.mouseClick);
            i++;
         }
         super.checkDataAvialable(function():*
         {
            sendNotification(NoticeConst.CS_PORT_GETCURPORT);
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().guildData,MainData.getInstance().cityData,MainData.getInstance().shipData,MainData.getInstance().ownFormationsData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:ModuleParams = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_PORT_SHIPLIST:
               this._view.refreshData(param1.getBody());
               break;
            case NoticeConst.SC_PORT_SHIPLISTFORME:
               _loc2_ = param1.getBody();
               this._view.areaPage.initPage(_loc2_.page_id,_loc2_.page_count);
               this._view.refreshData(param1.getBody());
               break;
            case NoticeConst.SC_PORT_LOOKSHIP:
               _loc2_ = param1.getBody();
               _loc3_ = new ModuleParams(ModuleName.module_CampShipInfoWindow,ModuleParams.act_Open);
               _loc3_.isCenter = true;
               _loc3_.isModel = false;
               _loc3_.data = _loc2_;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
               break;
            case NoticeConst.SC_PORT_UPDATESHIP:
               if(PortShipScene.portId != int(param1.getBody()))
               {
                  return;
               }
               this._view.callPage(this._view.areaPage.curPage);
               break;
            case NoticeConst.BATTLE_PLAY_END:
               this._view.callPage(this._view.areaPage.curPage);
               break;
            case NoticeConst.STAGE_RESIZE:
               this._view.resetPos();
               break;
            case GameScene.getBackNoticeName(ModuleName.module_WorldPortShipScene):
               this._view.callPage(this._view.areaPage.curPage);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PORT_SHIPLIST,NoticeConst.STAGE_RESIZE,NoticeConst.SC_PORT_SHIPLISTFORME,NoticeConst.SC_PORT_LOOKSHIP,NoticeConst.BATTLE_PLAY_END,GameScene.getBackNoticeName(ModuleName.module_WorldPortShipScene)];
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         _loc2_.transform.colorTransform = TransFormLib.light;
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         _loc2_.transform.colorTransform = TransFormLib.normal;
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_["data"].typeId == 4)
         {
            if(MainData.getInstance().userData.curSeaPort == PortShipScene.portId)
            {
               if(this._view.isHas)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("expeditionWorld.140"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
               }
               else
               {
                  sendNotification(NoticeConst.CS_ATTACKPORT_OCCUPY,ShipInfo(_loc2_["data"]).ship_id);
               }
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.141"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.CS_PORT_LOOKSHIP,ShipInfo(_loc2_["data"]).userId);
         }
      }
      
      private function goSelfRes(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDRES,MainData.getInstance().userData.curSeaPort);
      }
      
      private function goRes(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDRES,PortShipScene.portId);
      }
      
      private function pageChange(param1:Event) : void
      {
         this._view.callPage(this._view.areaPage.curPage);
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
   }
}

