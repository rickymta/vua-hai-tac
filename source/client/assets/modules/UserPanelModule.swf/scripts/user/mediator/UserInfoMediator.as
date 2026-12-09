package user.mediator
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.user.UserData;
   import game.manager.AssetManager;
   import game.modules.elves.proxys.ElvesProxy;
   import game.modules.user.model.FightingCapacityChangeADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.interfaces.INotification;
   import user.commands.GetGiftByCodeCommand;
   import user.commands.UserBuyBloodCommand;
   import user.commands.UserBuyMovementCommand;
   import user.proxy.UserNetProxy;
   import user.view.userInfoBox.BloodAddMC;
   import user.view.userInfoBox.InfoToolTip;
   import user.view.userInfoBox.MovementAddMC;
   import user.view.userInfoBox.PacksWindow;
   import user.view.userInfoBox.UserInfoBox;
   import user.view.userInfoBox.UserInfoBoxMC;
   import user.view.userInfoBox.VipPrivilegeWindow;
   import util.Globalization;
   
   public class UserInfoMediator extends PirateMediator
   {
      
      public static const NAME:String = "UserInfoMediator";
      
      private var movement:MovementAddMC;
      
      private var blood:BloodAddMC;
      
      private var tips:InfoToolTip;
      
      public function UserInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
         UISprite(param1.userBoxMC.head_pos).addEventListener(MouseEvent.CLICK,this.openRolePanel_Handler);
         UserInfoBoxMC(param1.userBoxMC).btn_addBlood.setToolTip(Globalization.getString("user.40"));
         UserInfoBoxMC(param1.userBoxMC).btn_addMovement.setToolTip(Globalization.getString("user.41"));
         UserInfoBoxMC(param1.userBoxMC).btn_setUp.setToolTip(Globalization.getString("user.93"));
         UserInfoBoxMC(param1.userBoxMC).btn_addBlood.addEventListener(MouseEvent.CLICK,this.addBloodHandler);
         UserInfoBoxMC(param1.userBoxMC).btn_addMovement.addEventListener(MouseEvent.CLICK,this.buyMovement_Handler);
         UserInfoBoxMC(param1.userBoxMC).btn_setUp.addEventListener(MouseEvent.CLICK,this.setUpNotice_Handler);
         UserInfoBoxMC(param1.userBoxMC).btn_chong.addEventListener(MouseEvent.CLICK,this.reChargeMoney_Handler);
         UserInfoBoxMC(param1.userBoxMC).btn_libao.addEventListener(MouseEvent.CLICK,this.getGiftPackage_Handler);
         UserInfoBox(param1).elvesBtn.addEventListener(MouseEvent.CLICK,this.onElvesClickHandler);
         checkDataAvialable(this.showDataHandler);
      }
      
      private function onElvesClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         if(PopUpCenter.containsWin(ModuleName.MODULE_ELVES))
         {
            _loc2_ = new ModuleParams(ModuleName.MODULE_ELVES,ModuleParams.act_Close);
         }
         else
         {
            _loc2_ = new ModuleParams(ModuleName.MODULE_ELVES,ModuleParams.act_Open);
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function setUpNotice_Handler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.SetUpCostNoticeWin);
         if(PopUpCenter.containsWin(ModuleName.SetUpCostNoticeWin))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         else
         {
            _loc2_.action = ModuleParams.act_Open;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function getGiftPackage_Handler(param1:MouseEvent) : void
      {
         var _loc2_:PacksWindow = null;
         if(PopUpCenter.containsWin(PacksWindow.NAME))
         {
            PopUpCenter.removePopUp(PacksWindow.NAME);
         }
         else
         {
            _loc2_ = new PacksWindow();
            _loc2_.addEventListener(PacksWindow.GET_PACKBYCODE,this.getPackByCodeHandler);
            PopUpCenter.addPopUp(PacksWindow.NAME,_loc2_,true);
         }
      }
      
      private function getPackByCodeHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_GET_GIFTBYCODE,param1.data);
      }
      
      private function reChargeMoney_Handler(param1:MouseEvent) : void
      {
         this.openRechargePanel(false);
      }
      
      private function openRechargePanel(param1:Boolean) : void
      {
         var _loc2_:VipPrivilegeWindow = null;
         if(Environment.loadingParams.canRecharge == 0)
         {
            PopUpCenter.alertWin(Globalization.getString("user.50"),null,null,true);
            return;
         }
         if(PopUpCenter.containsWin(VipPrivilegeWindow.NAME))
         {
            if(!param1)
            {
               PopUpCenter.removePopUp(VipPrivilegeWindow.NAME);
               return;
            }
            _loc2_ = PopUpCenter.getWinByName(VipPrivilegeWindow.NAME) as VipPrivilegeWindow;
         }
         else
         {
            _loc2_ = new VipPrivilegeWindow();
            PopUpCenter.addPopUp(VipPrivilegeWindow.NAME,_loc2_,true);
         }
         var _loc3_:int = MainData.getInstance().userData.init_vipgold + MainData.getInstance().userData.charge_gold;
         _loc2_.setData(MainData.getInstance().userData.vip,_loc3_,param1);
      }
      
      private function buyMovement_Handler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(MovementAddMC.NAME))
         {
            PopUpCenter.removePopUp(MovementAddMC.NAME);
            return;
         }
         this.movement = new MovementAddMC();
         this.movement.addEventListener(MovementAddMC.CONFIRM_ADDMOVEMENT,this.confirmAddMovementHandler);
         this.movement.setData(MainData.getInstance().userData.cur_execution,Environment.MAX_EXECUTION,MainData.getInstance().userData.vip,MainData.getInstance().userData.today_buy_execution_num);
         PopUpCenter.addPopUp(MovementAddMC.NAME,this.movement,true);
      }
      
      private function confirmAddMovementHandler(param1:DataEvent) : void
      {
         if(int(param1.data) == 0)
         {
            return;
         }
         var _loc2_:UserData = MainData.getInstance().userData;
         var _loc3_:int = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getTodayMaxBuyExecutionNum());
         var _loc4_:int = Environment.MAX_EXECUTION - _loc2_.cur_execution;
         var _loc5_:int = _loc3_ - _loc2_.today_buy_execution_num;
         _loc4_ = _loc5_ > _loc4_ ? _loc4_ : _loc5_;
         if(int(param1.data) > _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.44"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc6_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         var _loc7_:int = int(_loc6_.getBuyExecutionNeedGold(int(param1.data)));
         if(MainData.getInstance().userData.gold_num < _loc7_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.29"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_USER_BUYMOVEMENT,param1.data);
      }
      
      private function addBloodHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(BloodAddMC.NAME))
         {
            PopUpCenter.removePopUp(BloodAddMC.NAME);
            return;
         }
         this.blood = new BloodAddMC();
         this.blood.addEventListener(BloodAddMC.CONFIRM_ADD,this.confirmAddBloodHandler);
         var _loc2_:Number = Number(MainData.getInstance().userData.blood_package);
         var _loc3_:Number = Number(MainData.getInstance().userData.max_blood_package);
         var _loc4_:int = this.getBuyBloodPerBelly();
         var _loc5_:Number = MainData.getInstance().userData.belly_num * _loc4_;
         this.blood.setData(_loc2_,_loc3_,_loc5_,_loc4_);
         PopUpCenter.addPopUp(BloodAddMC.NAME,this.blood,true);
      }
      
      public function getBuyBloodPerBelly() : int
      {
         var _loc1_:UserNetProxy = facade.retrieveProxy(UserNetProxy.NAME) as UserNetProxy;
         return _loc1_.getBuyBloodPerBelly();
      }
      
      private function confirmAddBloodHandler(param1:DataEvent) : void
      {
         if(int(param1.data) <= 0)
         {
            return;
         }
         var _loc2_:UserData = MainData.getInstance().userData;
         var _loc3_:Number = _loc2_.max_blood_package - _loc2_.blood_package;
         if(int(param1.data) > _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.45"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc4_:Number = Math.ceil(int(param1.data) / this.getBuyBloodPerBelly());
         if(MainData.getInstance().userData.belly_num < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.30"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_USER_BUYBLOODPACKAGE,param1.data);
      }
      
      private function showDataHandler() : void
      {
         UserInfoBox(viewComponent).freshUserInfos(MainData.getInstance().userData,MainData.getInstance().groupData.roleModle.level,MainData.getInstance().groupData.allHeroesfightingCapacity);
         MainData.getInstance().userData.bindSetter("blood_package",this.blood_package_Handler);
         MainData.getInstance().userData.bindSetter("cur_execution",this.execution_num_Handler);
         MainData.getInstance().userData.bindSetter("vassal_execution",this.tokenChangeHandler);
         MainData.getInstance().userData.bindSetter("copy_execution",this.tokenChangeHandler);
         MainData.getInstance().userData.bindSetter("resource_execution",this.tokenChangeHandler);
         MainData.getInstance().userData.bindSetter("attack_execution",this.tokenChangeHandler);
         MainData.getInstance().userData.bindSetter("group_id",this.groupChange_Handler);
         MainData.getInstance().userData.bindSetter("vip",this.vipChange_Handler);
         MainData.getInstance().userData.bindSetter("belly_num",this.changeBelly_num_Handler);
         MainData.getInstance().userData.bindSetter("gold_num",this.changeGold_num_Handler);
         MainData.getInstance().userData.bindSetter("prestige_num",this.changePrestige_num_Handler);
         MainData.getInstance().userData.bindSetter("experience_num",this.changeExperience_num_Handler);
         MainData.getInstance().groupData.roleModle.bindSetter("level",this.levelChange_Handler);
         MainData.getInstance().groupData.roleModle.bindSetter("exp",this.levelChange_Handler);
         if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.HOSPITAL_ROOM))
         {
            MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.HOSPITAL_ROOM).bindSetter("level",this.blood_package_Handler);
         }
         AppFacade.instance.registerProxy(new ElvesProxy());
      }
      
      private function changeExperience_num_Handler(param1:Number) : void
      {
         UserInfoBoxMC(viewComponent.userBoxMC).txt_experence.text = UserInfoBox(viewComponent).getValue(param1);
         UserInfoBoxMC(viewComponent.userBoxMC).txt_experence.setToolTip(Globalization.getString("user.31") + param1);
      }
      
      private function changePrestige_num_Handler(param1:Number) : void
      {
         UserInfoBoxMC(viewComponent.userBoxMC).txt_pretige.text = UserInfoBox(viewComponent).getValue(param1);
         UserInfoBoxMC(viewComponent.userBoxMC).txt_pretige.setToolTip(Globalization.getString("user.32") + param1);
      }
      
      private function changeBelly_num_Handler(param1:Number) : void
      {
         UserInfoBoxMC(viewComponent.userBoxMC).txt_belly.text = UserInfoBox(viewComponent).getValue(param1);
         UserInfoBoxMC(viewComponent.userBoxMC).txt_belly.setToolTip(Globalization.getString("user.33") + param1);
      }
      
      private function changeGold_num_Handler(param1:Number) : void
      {
         UserInfoBoxMC(viewComponent.userBoxMC).txt_gold.text = UserInfoBox(viewComponent).getValue(param1);
         UserInfoBoxMC(viewComponent.userBoxMC).txt_gold.setToolTip(Globalization.getString("user.34") + param1);
      }
      
      private function changeUname_Handler() : void
      {
         UserInfoBoxMC(viewComponent.userBoxMC).txt_name.text = MainData.getInstance().userData.uname;
      }
      
      private function tokenChangeHandler(param1:Object) : void
      {
         var _loc2_:UserData = MainData.getInstance().userData;
         var _loc3_:Boolean = Boolean(_loc2_.vassal_execution) && Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23));
         var _loc4_:Boolean = Boolean(_loc2_.copy_execution);
         var _loc5_:Boolean = Boolean(_loc2_.resource_execution) && Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23));
         var _loc6_:Boolean = Boolean(_loc2_.attack_execution) && Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step29));
         UserInfoBox(viewComponent).resetToken(_loc3_,_loc4_,_loc5_,_loc6_);
      }
      
      private function groupChange_Handler(param1:int) : void
      {
         UserInfoBox(viewComponent).setGroup(param1);
      }
      
      private function vipChange_Handler(param1:int) : void
      {
         UserInfoBox(viewComponent).updateVIP(param1);
      }
      
      private function levelChange_Handler(param1:int) : void
      {
         var _loc2_:UserData = MainData.getInstance().userData;
         UserInfoBox(viewComponent).updateLevel(MainData.getInstance().groupData.roleModle.level);
         UserInfoBox(viewComponent).updateBlood(_loc2_.blood_package,_loc2_.max_blood_package);
      }
      
      private function execution_num_Handler(param1:int) : void
      {
         var _loc2_:UserData = MainData.getInstance().userData;
         UserInfoBox(viewComponent).updateExecution(_loc2_.cur_execution,Environment.MAX_EXECUTION);
         if(this.movement)
         {
            this.movement.setData(MainData.getInstance().userData.cur_execution,Environment.MAX_EXECUTION,MainData.getInstance().userData.vip,MainData.getInstance().userData.today_buy_execution_num);
         }
      }
      
      private function blood_package_Handler(param1:int) : void
      {
         var _loc2_:UserData = MainData.getInstance().userData;
         UserInfoBox(viewComponent).updateBlood(_loc2_.blood_package,_loc2_.max_blood_package);
         if(!this.blood)
         {
            return;
         }
         var _loc3_:Number = Number(MainData.getInstance().userData.blood_package);
         var _loc4_:Number = Number(MainData.getInstance().userData.max_blood_package);
         var _loc5_:int = this.getBuyBloodPerBelly();
         var _loc6_:Number = MainData.getInstance().userData.belly_num * _loc5_;
         this.blood.setData(_loc3_,_loc4_,_loc6_,_loc5_);
      }
      
      private function buyTired_Handler(param1:MouseEvent) : void
      {
      }
      
      private function openRolePanel_Handler(param1:MouseEvent) : void
      {
         if(!PopUpCenter.containsWin(ModuleName.module_UserPanel))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserPanel,ModuleParams.act_Open,1));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserPanel,ModuleParams.act_Close));
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_USER_BUYBLOODPACKAGE,UserBuyBloodCommand);
         facade.registerCommand(NoticeConst.CS_USER_BUYMOVEMENT,UserBuyMovementCommand);
         facade.registerCommand(NoticeConst.CS_GET_GIFTBYCODE,GetGiftByCodeCommand);
         facade.registerProxy(new UserNetProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_USER_BUYBLOODPACKAGE);
         facade.removeCommand(NoticeConst.CS_USER_BUYMOVEMENT);
         facade.removeCommand(NoticeConst.CS_GET_GIFTBYCODE);
         facade.removeProxy(UserNetProxy.NAME);
      }
      
      override protected function dataSource() : Array
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
         {
            return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().shipData];
         }
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [RoomsLib.getNoticeName(RoomsLib.HOSPITAL_ROOM),NoticeConst.BLOOD_OVER,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step23),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step29),NoticeConst.ONLINE_GIVE_GOLD,NoticeConst.FIGHT_CAPACITY_CHANGE,NoticeConst.BUY_ACTION,NoticeConst.SOUND_INIT,NoticeConst.ELVES_SETSTATE,NoticeConst.HIDE_USERINFOBOX,NoticeConst.SHOW_USERINFOBOX,NoticeConst.CHANGE_NAME_BACK,NoticeConst.CS_USERROLE_CHANGHEARIMG];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var userDt:UserData = null;
         var dt:FightingCapacityChangeADT = null;
         var mc:MovieClip = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case RoomsLib.getNoticeName(RoomsLib.HOSPITAL_ROOM):
               MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.HOSPITAL_ROOM).bindSetter("level",this.blood_package_Handler);
               break;
            case NoticeConst.BLOOD_OVER:
               if(Boolean(this.tips) && Boolean(this.tips.parent))
               {
                  return;
               }
               userDt = MainData.getInstance().userData;
               if(userDt.blood_package == 0)
               {
                  mc = AssetManager.getMc("Blood_OverMC");
                  mc.x = 20;
                  mc.y = 18;
                  mc.addEventListener("over",function overHandler():void
                  {
                     if(!tips.parent)
                     {
                        mc.stop();
                        mc.parent.removeChild(mc);
                     }
                  });
                  UserInfoBox(viewComponent).userBoxMC.addChild(mc);
                  this.tips = this.tips || new InfoToolTip();
                  this.tips.setData(Globalization.getString("user.49"));
                  this.tips.x = UserInfoBox(viewComponent).userBoxMC.btn_addBlood.x + 12;
                  this.tips.y = UserInfoBox(viewComponent).userBoxMC.btn_addBlood.y - this.tips.height + 5;
                  UserInfoBox(viewComponent).userBoxMC.addChild(this.tips);
               }
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step23):
               this.tokenChangeHandler(null);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step29):
               this.tokenChangeHandler(null);
               break;
            case NoticeConst.ONLINE_GIVE_GOLD:
               this.openRechargePanel(notification.getBody());
               break;
            case NoticeConst.FIGHT_CAPACITY_CHANGE:
               dt = notification.getBody() as FightingCapacityChangeADT;
               UserInfoBox(viewComponent).updateZhanli(dt.changeTo,dt.isUp,dt.useAnimation);
               break;
            case NoticeConst.BUY_ACTION:
               this.buyMovement_Handler(null);
               break;
            case NoticeConst.SOUND_INIT:
               if(!notification.getBody())
               {
                  UserInfoBox(viewComponent).closeSound(false);
               }
               break;
            case NoticeConst.ELVES_SETSTATE:
               UserInfoBox(viewComponent).setElvesState(notification.getBody());
               break;
            case NoticeConst.HIDE_USERINFOBOX:
               UserInfoBox(viewComponent).userBoxMC.token_conquer.visible = false;
               UserInfoBox(viewComponent).userBoxMC.token_copyBattle.visible = false;
               UserInfoBox(viewComponent).userBoxMC.token_source.visible = false;
               UserInfoBox(viewComponent).userBoxMC.token_portBattle.visible = false;
               UserInfoBox(viewComponent).elvesBtn.visible = false;
               break;
            case NoticeConst.SHOW_USERINFOBOX:
               UserInfoBox(viewComponent).userBoxMC.token_conquer.visible = true;
               UserInfoBox(viewComponent).userBoxMC.token_copyBattle.visible = true;
               UserInfoBox(viewComponent).userBoxMC.token_source.visible = true;
               UserInfoBox(viewComponent).userBoxMC.token_portBattle.visible = true;
               UserInfoBox(viewComponent).elvesBtn.visible = true;
               break;
            case NoticeConst.CHANGE_NAME_BACK:
               this.changeUname_Handler();
               break;
            case NoticeConst.CS_USERROLE_CHANGHEARIMG:
               UserInfoBox(viewComponent).freshUserInfos(MainData.getInstance().userData,MainData.getInstance().groupData.roleModle.level,MainData.getInstance().groupData.allHeroesfightingCapacity);
         }
      }
   }
}

