package MVC.view
{
   import MVC.model.TeamWarDataProxy;
   import control.PreLoaderOfTW;
   import game.mvc.AppFacade;
   import manager.SourceManagerOfTW;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import netRequestStruck.RequestOneBattleStruck;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.DisplayHelper;
   
   public class WarPreLoadMediator extends Mediator
   {
      
      public static const NAME:String = "WarPreLoadMediator";
      
      private var _preloader:PreLoaderOfTW;
      
      private var _needGetBattleidList:Array;
      
      private var _sourceLoadCount:uint = 0;
      
      private var _maskSkin:UISprite;
      
      public function WarPreLoadMediator()
      {
         super(NAME);
      }
      
      private function startLoad() : void
      {
         if(!this._maskSkin)
         {
            this._maskSkin = new UISprite();
            this._maskSkin.graphics.beginFill(0,1);
            this._maskSkin.graphics.drawRect(0,0,Core.stgW,Core.stgH);
            this._maskSkin.graphics.endFill();
            SourceManagerOfTW.instance.toplayer.addChild(this._maskSkin);
         }
         this.disposeLoad();
         this._preloader = new PreLoaderOfTW();
         this._preloader.start(this.onLoadComplete,this.onLoadError);
      }
      
      private function disposeLoad() : void
      {
         if(this._preloader)
         {
            this._preloader.dispose();
            this._preloader = null;
         }
      }
      
      private function getOneBattleRequestData(param1:int, param2:int) : RequestOneBattleStruck
      {
         var _loc3_:RequestOneBattleStruck = new RequestOneBattleStruck();
         _loc3_.battleid = param1;
         _loc3_.stageid = param2;
         return _loc3_;
      }
      
      private function loadNextBattleData() : void
      {
         var _loc1_:RequestOneBattleStruck = this._needGetBattleidList[this._sourceLoadCount] as RequestOneBattleStruck;
         this.sendNotification(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA,_loc1_);
      }
      
      private function onLoadComplete() : void
      {
         this.sendNotification(NOTIFACATION_NAMES.GET_WAR_BATTLE_LIST);
      }
      
      private function onLoadError() : void
      {
         this.disposeLoad();
         this.sendNotification(NOTIFACATION_NAMES.WAR_ERROR_PRELOAD);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NOTIFACATION_NAMES.WAR_START_PRELOAD,NOTIFACATION_NAMES.RESULT_WAR_BATTLE_LIST,NOTIFACATION_NAMES.RESULT_LOAD_SOURCE_TW];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:TeamWarDataProxy = null;
         var _loc3_:RequestOneBattleStruck = null;
         var _loc4_:RequestOneBattleStruck = null;
         var _loc5_:RequestOneBattleStruck = null;
         switch(param1.getName())
         {
            case NOTIFACATION_NAMES.WAR_START_PRELOAD:
               this.startLoad();
               break;
            case NOTIFACATION_NAMES.RESULT_WAR_BATTLE_LIST:
               _loc2_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               if(_loc2_)
               {
                  if(_loc2_.battleList)
                  {
                     this._needGetBattleidList = new Array();
                     if(!_loc2_.battleList.isStage1BattleEnd)
                     {
                        _loc3_ = this.getOneBattleRequestData(_loc2_.battleList.getStage1CurrentBattleid(),1);
                        this._needGetBattleidList.push(_loc3_);
                     }
                     if(!_loc2_.battleList.isStage2BattleEnd)
                     {
                        _loc4_ = this.getOneBattleRequestData(_loc2_.battleList.getStage2CurrentBattleid(),2);
                        this._needGetBattleidList.push(_loc4_);
                     }
                     if(!_loc2_.battleList.isStage3BattleEnd)
                     {
                        _loc5_ = this.getOneBattleRequestData(_loc2_.battleList.getStage3CurrentBattleid(),3);
                        this._needGetBattleidList.push(_loc5_);
                     }
                     if(_loc2_.battleList.isStage1BattleEnd && _loc2_.battleList.isStage2BattleEnd && _loc2_.battleList.isStage3BattleEnd)
                     {
                        DisplayHelper.removeFromStage(this._maskSkin);
                        this.sendNotification(NOTIFACATION_NAMES.WAR_END_PRELOAD);
                     }
                     else
                     {
                        this.loadNextBattleData();
                     }
                  }
               }
               break;
            case NOTIFACATION_NAMES.RESULT_LOAD_SOURCE_TW:
               ++this._sourceLoadCount;
               if(this.isBattleiniSourceFinished)
               {
                  DisplayHelper.removeFromStage(this._maskSkin);
                  sendNotification(NOTIFACATION_NAMES.WAR_END_PRELOAD);
               }
               else
               {
                  this.loadNextBattleData();
               }
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
         DisplayHelper.removeFromStage(this._maskSkin);
      }
      
      private function get isBattleiniSourceFinished() : Boolean
      {
         if(this._needGetBattleidList == null || this._needGetBattleidList.length == 0 || this._sourceLoadCount >= this._needGetBattleidList.length)
         {
            return true;
         }
         return false;
      }
      
      private function get isBattleiniFinished() : Boolean
      {
         var _loc2_:uint = 0;
         if(!this._needGetBattleidList)
         {
            return true;
         }
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         var _loc3_:int = 0;
         while(_loc3_ < this._needGetBattleidList.length)
         {
            _loc2_ = uint((this._needGetBattleidList[_loc3_] as RequestOneBattleStruck).battleid);
            if(!_loc1_.hasBattleDataByid(_loc2_))
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
   }
}

