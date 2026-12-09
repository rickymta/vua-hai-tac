package manlymodule.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.model.DataProxy;
   import manlymodule.mvc.model.ServiceProxy;
   import manlymodule.mvc.view.components.AdvancedLayerComp;
   import manlymodule.mvc.view.components.AdvancedTwoManlyHeroComp;
   import manlymodule.mvc.view.components.HelpComp;
   import manlymodule.mvc.view.components.ManlyComp;
   import manlymodule.mvc.view.components.SceneBTNComp;
   import manlymodule.mvc.view.components.StrengthenLayerComp;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ManlyMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "manlymodule.mvc.view.ManlyMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function ManlyMediator(param1:ManlyComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().tavernData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY);
            facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY);
         });
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY,NoticeConst.MANLY_ADV_LOOKHERO,NoticeConst.MANLY_SENCE_LV_UP,NoticeConst.LOOK_MANLY_TWO_HEROINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY:
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.MANLY_ADV_LOOKHERO:
               PopUpCenter.addPopUp(AdvancedLayerComp.NAME,this.comp.advancedLayer,true,true,this._noteBody);
               break;
            case NoticeConst.MANLY_SENCE_LV_UP:
               this.comp.close();
               GameScene.enterScene(GameScene.MANLY_MODULE);
               break;
            case NoticeConst.LOOK_MANLY_TWO_HEROINFO:
               PopUpCenter.addPopUp(AdvancedTwoManlyHeroComp.NAME,this.comp.advancedTwoManlyLayer,true,true,this._noteBody);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:TaskInfo = null;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case SceneBTNComp.BTN_QIANGHUA:
                        PopUpCenter.addPopUp(StrengthenLayerComp.NAME,this.comp.strengthenLayer,true,true);
                        _loc3_ = MainData.getInstance().taskData.getTaskInfo(72106);
                        if(_loc3_ != null && _loc3_.taskState == TaskState.t_Execute)
                        {
                           this._serviceProxy.roleTaskSend();
                        }
                        break;
                     case SceneBTNComp.BTN_JINJIE:
                        if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
                        {
                           sendNotification(NoticeConst.OPEN_MANLY_HERO_WINDOW);
                        }
                        break;
                     case SceneBTNComp.BTN_HELP:
                        if(MainData.getInstance().manlyData.manlyLv != 0)
                        {
                           sendNotification(NoticeConst.OPEN_MANLY_TWO_HEROWINDOW);
                        }
                        else
                        {
                           PopUpCenter.addPopUp(HelpComp.NAME,new HelpComp(this._dataProxy.dataVO.help),true,true);
                        }
                        break;
                     case SceneBTNComp.BTN_EXIT:
                        GameScene.closeScene(GameScene.MANLY_MODULE);
                  }
            }
         }
      }
      
      public function get comp() : ManlyComp
      {
         return viewComponent as ManlyComp;
      }
   }
}

