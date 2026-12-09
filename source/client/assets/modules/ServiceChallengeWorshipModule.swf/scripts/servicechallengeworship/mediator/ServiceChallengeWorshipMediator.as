package servicechallengeworship.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.formation.FormationData;
   import game.manager.XmlManager;
   import game.modules.serviceChallenge.ServiceChallengeType;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import servicechallengeworship.util.ServiceChallengeWorshipUtil;
   import servicechallengeworship.view.ChampFormationWin;
   import servicechallengeworship.view.FightChampWin;
   import servicechallengeworship.view.LookChampWin;
   import servicechallengeworship.view.ServiceChallengeWorshipWindow;
   import util.ButtonBehavior;
   import util.Globalization;
   
   public class ServiceChallengeWorshipMediator extends PirateMediator
   {
      
      public static const NAME:String = "ServiceChallengeWorshipMediator";
      
      private var _ui:ServiceChallengeWorshipWindow;
      
      private var myIndex:int = -1;
      
      private var defaultComment:String;
      
      private var champObj:Object;
      
      private var champFormationData:Object;
      
      public function ServiceChallengeWorshipMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         super(param1,param2);
         this.defaultComment = "";
         var _loc5_:int = 0;
         var _loc6_:* = XmlManager.worship.worship;
         for each(_loc3_ in _loc6_)
         {
            this.defaultComment = _loc3_.@defaultComment;
         }
         _loc4_ = ServiceChallengeWorshipUtil.maxWorshipCount();
         this._ui = param2 as ServiceChallengeWorshipWindow;
         this._ui.addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
         this._ui.btn.addEventListener(MouseEvent.CLICK,this.onclick);
         this._ui.btn.setToolTip(StringUtil.substitute(Globalization.getString("servicechallengeworship.24"),_loc4_));
         this._ui.treatBtn.addEventListener(MouseEvent.CLICK,this.onTreat);
         this._ui.worshipPerDay.addEventListener(MouseEvent.CLICK,this.onWorshipPerdayClick);
         this._ui.fightChampBtn.addEventListener(MouseEvent.CLICK,this.openFightChampHandler);
         this._ui.formationBtn.addEventListener(MouseEvent.CLICK,this.formationHandler);
         this._ui.viewPkBtn.addEventListener(MouseEvent.CLICK,this.onViewPk);
         this._ui.exitBtn.addEventListener(MouseEvent.CLICK,this.onExit);
      }
      
      private function formationHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_Formation))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function openFightChampHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_GET_FIGHT_CHAMPINFO,false);
      }
      
      private function onWorshipPerdayClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_STRIDE_WORSHIP_PERDAY,ServiceChallengeType.KING_CHALLENGE);
      }
      
      protected function onViewPk(param1:Event) : void
      {
         var _loc2_:int = int(MainData.getInstance().serviceChallengeData.id);
         GameScene.enterScene(GameScene.SERVICE_CHALLENGE,_loc2_);
      }
      
      protected function onExit(param1:Event) : void
      {
         var _loc2_:ModuleParams = null;
         _loc2_ = new ModuleParams(ModuleName.SERVICE_CHALLENGE_WORSHIP_COMMENT,ModuleParams.act_Close);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         _loc2_ = new ModuleParams(ModuleName.SERVICE_CHALLENGE_WORSHIP_TREAT,ModuleParams.act_Close);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         GameScene.closeScene(GameScene.SERVICE_CHALLENGE_WORSHIP);
      }
      
      protected function onTreat(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.SERVICE_CHALLENGE_WORSHIP_COMMENT);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      protected function onclick(param1:MouseEvent) : void
      {
         this.opTreat();
      }
      
      protected function showHandler(param1:Event) : void
      {
         this.myIndex = -1;
         this._ui.btn.visible = this._ui.treatBtn.visible = false;
         this._ui.viewPkBtn.visible = false;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:int = ServiceChallengeWorshipUtil.currentViewId();
         this._ui.viewPkBtn.visible = !ServiceChallengeWorshipUtil.judgeInTimeById(MainData.getInstance().serviceChallengeData.id);
         this._ui.setPkNum(_loc1_);
         sendNotification(NoticeConst.CS_SERVICEOLYMPIC_GETTEMPLEINFO);
         sendNotification(NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY,ServiceChallengeType.KING_CHALLENGE);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().serviceChallengeData];
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:FightChampWin = null;
         var _loc11_:FormationData = null;
         var _loc12_:ChampFormationWin = null;
         var _loc13_:LookChampWin = null;
         var _loc14_:* = undefined;
         var _loc15_:String = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_SERVICEOLYMPIC_GETTEMPLEINFO:
               _loc2_ = 0;
               _loc3_ = param1.getBody() as Array;
               this.champObj = _loc3_[0];
               _loc4_ = false;
               this.myIndex = -1;
               _loc5_ = int(Config.serverID.replace("game",""));
               for each(_loc14_ in _loc3_)
               {
                  if(_loc14_.server_id == _loc5_ && MainData.getInstance().userData.uid == int(_loc14_.uid))
                  {
                     _loc4_ = true;
                     this.myIndex = _loc2_;
                  }
                  this._ui.items[_loc2_].setData(int(_loc14_.uid),_loc14_.server_name,_loc14_.uname,int(_loc14_.htid),_loc2_,_loc14_.msg,this.defaultComment);
                  _loc2_++;
               }
               this._ui.btn.visible = !_loc4_;
               this._ui.treatBtn.visible = _loc4_;
               break;
            case NoticeConst.SC_SERVICEOLYMPIC_LEAVEMSG:
               _loc6_ = int(param1.getBody().index);
               _loc7_ = param1.getBody().msg;
               this._ui.items[this.myIndex].setComment(_loc7_,this.defaultComment);
               break;
            case NoticeConst.STAGE_RESIZE:
               this._ui.stageResize();
               break;
            case NoticeConst.SC_STRIDE_WORSHIP_PERDAY:
            case NoticeConst.SC_GET_STRIDE_WORSHIP_PERDAY:
               _loc8_ = param1.getBody();
               if(_loc8_.type == ServiceChallengeType.KING_CHALLENGE)
               {
                  _loc15_ = _loc8_.isGet ? Globalization.getString("ServiceChallenge.91") : Globalization.getString("ServiceChallenge.92");
                  this._ui.worshipPerDay.setToolTip(_loc15_);
                  ButtonBehavior.setBtnStatus(this._ui.worshipPerDay,!_loc8_.isGet);
               }
               break;
            case NoticeConst.SC_FIGHT_GETCHAMPINFO:
               _loc9_ = param1.getBody();
               this.champFormationData = _loc9_;
               _loc10_ = new FightChampWin();
               _loc10_.setBossHeroFormationInfo(_loc9_,this.champObj.uname);
               _loc11_ = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
               _loc10_.setLeftHeroFormationInfo(_loc11_.heroList);
               PopUpCenter.addPopUp(FightChampWin.NAME,_loc10_,true,true);
               break;
            case NoticeConst.CS_SEND_LOOKCHAMP_FORMATION:
               _loc12_ = new ChampFormationWin();
               this.champFormationData = param1.getBody();
               _loc12_.setBossHeroFormationInfo(this.champFormationData,this.champObj.uname);
               PopUpCenter.addPopUp(ChampFormationWin.NAME,_loc12_,true,true);
               break;
            case NoticeConst.SC_GET_FIGHT_CHAMPINFO:
               this.champFormationData = param1.getBody();
               _loc13_ = new LookChampWin();
               _loc13_.setChampData(this.champObj,this.champFormationData);
               PopUpCenter.addPopUp(LookChampWin.NAME,_loc13_,true,true);
               break;
            case NoticeConst.SC_TOGETFIGHTCHAMP_AWARD:
               if(PopUpCenter.containsWin(LookChampWin.NAME))
               {
                  PopUpCenter.removePopUp(LookChampWin.NAME);
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SERVICEOLYMPIC_GETTEMPLEINFO,NoticeConst.SC_SERVICEOLYMPIC_LEAVEMSG,NoticeConst.STAGE_RESIZE,NoticeConst.SC_STRIDE_WORSHIP_PERDAY,NoticeConst.SC_GET_STRIDE_WORSHIP_PERDAY,NoticeConst.SC_FIGHT_GETCHAMPINFO,NoticeConst.CS_SEND_LOOKCHAMP_FORMATION,NoticeConst.SC_GET_FIGHT_CHAMPINFO,NoticeConst.SC_TOGETFIGHTCHAMP_AWARD];
      }
      
      private function opTreat() : void
      {
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.SERVICE_CHALLENGE_WORSHIP_TREAT);
         _loc1_.data = this.myIndex;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
   }
}

