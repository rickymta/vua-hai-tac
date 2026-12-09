package game.modules.world.mediator
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.WorldMapScene;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class WorldMapSceneMediator extends PirateMediator
   {
      
      public static const NAME:String = "WorldMapSceneMediator";
      
      public var _view:WorldMapScene;
      
      public function WorldMapSceneMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         this._view = viewComponent as WorldMapScene;
         super.checkDataAvialable(function():void
         {
            var _loc1_:Array = WordMapUtil.getAllForceList();
            if(_loc1_.length)
            {
               sendNotification(NoticeConst.CS_WORLD_GETENEMIESDEFATNUM,_loc1_);
            }
            sendNotification(NoticeConst.CS_MAP_MAPINFO);
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().cityData,MainData.getInstance().guildData,MainData.getInstance().taskData,MainData.getInstance().shipData];
      }
      
      public function show() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PORT_MOVEINPORT,NoticeConst.SC_CITY_MOVEINTOWN,NoticeConst.SC_MAP_MAPINFO,NoticeConst.SC_PORT_RESGIVEUP,NoticeConst.SC_PORT_RESSIGNUP,NoticeConst.SC_WORLD_SETGROUP,NoticeConst.SC_WORLD_UPDATEWORLDRES,NoticeConst.SC_WORLD_GETENEMIESDEFATNUM,NoticeConst.WORLDMAP_GOEXIT,NoticeConst.WORLDMAP_GOTOWN,NoticeConst.STAGE_RESIZE,NoticeConst.WORLDMAP_TALKEND];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_PORT_MOVEINPORT:
               this.sendNotification(NoticeConst.ENTER_SEAPORT,MainData.getInstance().userData.curSeaPort);
               break;
            case NoticeConst.SC_CITY_MOVEINTOWN:
               _loc2_ = int(param1.getBody());
               this._view.runMoving(_loc2_);
               break;
            case NoticeConst.SC_MAP_MAPINFO:
               this._view.showMapInfo(param1.getBody());
               break;
            case NoticeConst.SC_PORT_RESGIVEUP:
               break;
            case NoticeConst.SC_WORLD_UPDATEWORLDRES:
               this._view.updateRes(param1.getBody());
               break;
            case NoticeConst.SC_PORT_RESSIGNUP:
               _loc3_ = param1.getBody();
               switch(_loc3_.error_code)
               {
                  case 10001:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.92")});
                     break;
                  case 10002:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.93")});
                     break;
                  case 10003:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.94")});
                     break;
                  case 10004:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.95")});
                     break;
                  case 11000:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.233")});
                     break;
                  default:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.234")});
               }
               break;
            case NoticeConst.SC_WORLD_SETGROUP:
               this.setGroupComplete(param1.getBody());
               break;
            case NoticeConst.SC_WORLD_GETENEMIESDEFATNUM:
               WordMapUtil.initForceList(param1.getBody());
               break;
            case NoticeConst.WORLDMAP_GOEXIT:
               this._view.sceneMiddle.goExit(int(param1.getBody()));
               break;
            case NoticeConst.WORLDMAP_GOTOWN:
               this._view.sceneMiddle.goTown(int(param1.getBody()));
               break;
            case NoticeConst.STAGE_RESIZE:
               this._view.stageResize();
               break;
            case NoticeConst.WORLDMAP_TALKEND:
               this._view.talkEnd();
         }
      }
      
      private function setGroupComplete(param1:Object) : void
      {
         var data:Object = param1;
         var mc:MovieClip = AssetManager.getMc("WORLD_SELECTGROUP_MC_" + MainData.getInstance().userData.group_id);
         sendNotification(NoticeConst.SHOWTIPS_MC,mc);
         this._view.mouseChildren = false;
         Core.frameAdv.delayedCall(mc.totalFrames,function():void
         {
            _view.mouseChildren = true;
            sendNotification(NoticeConst.CS_CITY_MOVEINTOWN,int(data));
         });
      }
      
      private function timerEvent(param1:Event) : void
      {
         this._view.lbltimes.text = this._view.timers.nextTimeFormat;
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
   }
}

