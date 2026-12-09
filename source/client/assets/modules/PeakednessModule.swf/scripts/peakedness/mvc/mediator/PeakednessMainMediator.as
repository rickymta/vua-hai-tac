package peakedness.mvc.mediator
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.events.ModuleEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.ImgButton;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import peakedness.mvc.command.PeakednessMainCommand;
   import peakedness.mvc.proxy.PeakednessBoxProxy;
   import peakedness.mvc.proxy.PeakednessMainProxy;
   import peakedness.mvc.view.PeakednessHelpWindow;
   import peakedness.mvc.view.PeakednessMainWindow;
   import peakedness.mvc.view.win.PeakednessAwardWin;
   import util.Globalization;
   import util.openModule;
   
   public class PeakednessMainMediator extends PirateMediator
   {
      
      public static const NAME:String = "peakedness.mvc.mediator.PeakednessMainMediator";
      
      public static const SHOWHIREWIN:String = "showHireWin";
      
      private var isHaveStarReward:Boolean;
      
      private var formation:Object;
      
      private var challenge_num_bought:int;
      
      private var reward:Object;
      
      private var freeChallengeNum:int;
      
      private var resetNumMax:int;
      
      private var _showData:Object;
      
      public function PeakednessMainMediator(param1:PeakednessMainWindow = null)
      {
         super(NAME,param1);
         this.view.addEventListener(ModuleEvent.modulePart_Show,this.onShowHandler);
      }
      
      protected function onShowHandler(param1:ModuleEvent) : void
      {
         this.view.removeEventListener(ModuleEvent.modulePart_Show,this.onShowHandler);
         this._showData = param1.data;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO);
         if(Boolean(this._showData) && this._showData == SHOWHIREWIN)
         {
            this.onHireHandler(null);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PeakednessMainProxy());
         facade.registerProxy(new PeakednessBoxProxy());
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_RESET,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_BOX_GETSTARREWARD,PeakednessMainCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PeakednessMainProxy.NAME);
         facade.removeProxy(PeakednessBoxProxy.NAME);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_BUYCHALLENGETIMES);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_RESET);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_BOX_GETSTARREWARD);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_MAIN_GETINFO,NoticeConst.SC_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,NoticeConst.SC_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,NoticeConst.SC_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,NoticeConst.SC_PEAKEDNESS_MAIN_RESET,NoticeConst.SC_PEAKEDNESS_OPENWIN_ENEMYFORMATION,NoticeConst.SC_PEAKEDNESS_BOX_GETSTARREWARD,NoticeConst.SC_PEAKEDNESS_GETLEVELAWRD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_GETLEVELAWRD:
               this.checkBag(_loc2_);
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_BUYCHALLENGETIMES:
               this.getInfo();
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO:
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD:
               this.getInfo();
               this.playGameOver(_loc2_);
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD:
               this.getInfo();
               this.playGameOver(_loc2_);
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_GETINFO:
               this.initData(_loc2_);
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_RESET:
               this.getInfo();
               break;
            case NoticeConst.SC_PEAKEDNESS_OPENWIN_ENEMYFORMATION:
               break;
            case NoticeConst.SC_PEAKEDNESS_BOX_GETSTARREWARD:
               this.getInfo();
         }
      }
      
      private function playGameOver(param1:Object) : void
      {
         var mc:MovieClip = null;
         var body:Object = param1;
         var level:int = int(body.level);
         if(level >= 11)
         {
            mc = AssetManager.getMc("peakedNessOverMC");
            this.view.addChild(mc);
            mc.x = 650;
            mc.y = (this.view.height - mc.height) / 2;
            TweenMax.to(mc,1.5,{"onComplete":function():void
            {
               if(mc.parent)
               {
                  mc.parent.removeChild(mc);
               }
            }});
         }
      }
      
      private function checkBag(param1:Object) : void
      {
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc2_:int = int(param1.type);
         var _loc3_:Boolean = Boolean(param1.isDouble);
         var _loc4_:int = int(param1.difficult);
         var _loc5_:Array = [];
         if(this.reward)
         {
            for each(_loc6_ in this.reward.common)
            {
               _loc7_ = new Object();
               _loc7_.itemTempId = _loc6_.item_template_id;
               _loc7_.num = int(_loc6_.item_num);
               _loc5_.push(_loc7_);
            }
         }
         if(MainData.getInstance().bagData.userBag.checkBagIsFull(_loc5_))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.54"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,{
               "type":_loc2_,
               "difficult":_loc4_
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,{
               "type":_loc2_,
               "difficult":_loc4_
            });
         }
      }
      
      private function getInfo() : void
      {
         sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO);
      }
      
      private function initData(param1:Object) : void
      {
         var _loc2_:XMLList = null;
         if(param1)
         {
            _loc2_ = XmlManager.mountain_challengeXml.mountain_challenge;
            this.freeChallengeNum = _loc2_[0].@freeChallengeNum;
            this.resetNumMax = _loc2_[0].@resetNumMax;
            this.view.tf_Challenge.text = param1.challenge_num_rest + "/" + this.freeChallengeNum;
            this.view.tf_Star.text = param1.current_star_num;
            this.view.tf_Reset.text = param1.reset_num_rest + "/" + this.resetNumMax;
            this.challenge_num_bought = param1.challenge_num_bought;
            this.reward = param1.va_info.reward;
            this.setButtonState(param1);
            this.setFormation(param1);
            this.setLevelList(param1);
            this.removeEvent();
            this.initEvent();
         }
      }
      
      private function removeEvent() : void
      {
         var _loc1_:ImgButton = null;
         this.view.formationBtn.removeEventListener(MouseEvent.CLICK,this.onFormationHandler);
         this.view.hireBtn.removeEventListener(MouseEvent.CLICK,this.onHireHandler);
         this.view.shopBtn.removeEventListener(MouseEvent.CLICK,this.onShopHandler);
         this.view.bagBtn.removeEventListener(MouseEvent.CLICK,this.onBagHandler);
         this.view.partnerBtn.removeEventListener(MouseEvent.CLICK,this.onPartnerHandler);
         for each(_loc1_ in this.view.chooseUI.chooseBtnList)
         {
            _loc1_.removeEventListener(MouseEvent.CLICK,this.onChooseViewEvent);
         }
         this.view.btn_buy.removeEventListener(MouseEvent.CLICK,this.onBuyHandler);
         this.view.btn_reset.removeEventListener(MouseEvent.CLICK,this.onResetHandler);
      }
      
      protected function onHireHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.HIRE_HERO_MODULE,ModuleParams.act_Open,null,true,true));
      }
      
      private function setFormation(param1:Object) : void
      {
         this.formation = param1.va_info["formation"];
      }
      
      private function initEvent() : void
      {
         var _loc1_:ImgButton = null;
         this.view.formationBtn.addEventListener(MouseEvent.CLICK,this.onFormationHandler);
         this.view.hireBtn.addEventListener(MouseEvent.CLICK,this.onHireHandler);
         this.view.shopBtn.addEventListener(MouseEvent.CLICK,this.onShopHandler);
         this.view.bagBtn.addEventListener(MouseEvent.CLICK,this.onBagHandler);
         this.view.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpHandler);
         this.view.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartnerHandler);
         for each(_loc1_ in this.view.chooseUI.chooseBtnList)
         {
            _loc1_.addEventListener(MouseEvent.CLICK,this.onChooseViewEvent);
         }
         this.view.btn_buy.addEventListener(MouseEvent.CLICK,this.onBuyHandler);
         this.view.btn_reset.addEventListener(MouseEvent.CLICK,this.onResetHandler);
      }
      
      protected function onPartnerHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open,null,true,true));
      }
      
      protected function onHelpHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp("peakednesshelpwin",new PeakednessHelpWindow(),true,true);
      }
      
      protected function onBagHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,true,true));
      }
      
      protected function onShopHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.PEAKEDNESS_SHOP_MODULE,ModuleParams.act_Open,null,true,true));
      }
      
      private function onFormationHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.PEAKEDNESS_FORMATION_MODULE,ModuleParams.act_Open,null,true,true));
      }
      
      protected function onResetHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var resetNum:int = int(this.view.tf_Reset.text.split("/")[0]);
         var challengeNum:int = int(this.view.tf_Challenge.text.split("/")[0]);
         if(this.view.chooseUI.isHavePointReward)
         {
            PopUpCenter.confirmWin2(Globalization.getString("peakedness.10"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
         else if(this.isHaveStarReward)
         {
            PopUpCenter.confirmWin2(Globalization.getString("peakedness.11"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
         else if(resetNum > 0 && challengeNum > 0)
         {
            PopUpCenter.confirmWin2(Globalization.getString("peakedness.12"),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_RESET);
            },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
         else if(resetNum <= 0)
         {
            PopUpCenter.confirmWin2(Globalization.getString("peakedness.13"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
         else
         {
            PopUpCenter.confirmWin2(Globalization.getString("peakedness.14"),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_RESET);
            },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
      }
      
      protected function onBuyHandler(param1:MouseEvent) : void
      {
         var challengeXml:XMLList = null;
         var goldArr:Array = null;
         var gold:int = 0;
         var event:MouseEvent = param1;
         var challengeNum:int = int(this.view.tf_Challenge.text.split("/")[0]);
         if(challengeNum >= this.freeChallengeNum)
         {
            PopUpCenter.confirmWin2(Globalization.getString("peakedness.15"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
         else
         {
            challengeXml = XmlManager.mountain_challengeXml.mountain_challenge;
            goldArr = String(challengeXml[0].@ChallengeNumCost).split(",");
            this.challenge_num_bought = Math.min(goldArr.length - 1,this.challenge_num_bought);
            gold = int(goldArr[this.challenge_num_bought].split("|")[1]);
            if(MainData.getInstance().userData.gold_num >= gold)
            {
               PopUpCenter.confirmWin2(StringUtil.substitute(Globalization.getString("peakedness.16"),gold),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,{"challenge_num_bought":challenge_num_bought});
               },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
            else
            {
               PopUpCenter.confirmWin2(Globalization.getString("peakedness.17"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
         }
      }
      
      protected function onChooseViewEvent(param1:MouseEvent) : void
      {
         var choose:int = 0;
         var difficult:int = 0;
         var itemName:String = null;
         var num:int = 0;
         var str:String = null;
         var itemStr:String = null;
         var curChearr:Array = null;
         var win:PeakednessAwardWin = null;
         var obj:Object = null;
         var ob:Object = null;
         var event:MouseEvent = param1;
         choose = int(String(event.target.name).replace("level_",""));
         var challengeNum:int = int(this.view.tf_Challenge.text.split("/")[0]);
         if(this.view.chooseUI.listData[choose + 1].hasFinished != 1)
         {
            openModule(ModuleName.PEAKEDNESS_FORMATION_MODULE,true,{
               "type":choose,
               "challenge_num":challengeNum
            },true,true);
         }
         else if(this.view.chooseUI.listData[choose + 1].hasGotReward == 0)
         {
            difficult = int(this.view.chooseUI.listData[choose + 1].difficult);
            itemName = "";
            num = 0;
            str = Globalization.getString("peakedness.18");
            itemStr = "";
            curChearr = [];
            if(this.reward)
            {
               for each(obj in this.reward.common)
               {
                  itemName = MessageReceive.getItemColorName(obj.item_template_id);
                  num = int(obj.item_num);
                  itemStr += itemName + "*" + num + "，";
                  ob = new Object();
                  ob.itemTempId = obj.item_template_id;
                  ob.num = int(obj.item_num);
                  curChearr.push(ob);
               }
            }
            itemStr = itemStr.slice(0,itemStr.length - 1);
            str = StringUtil.substitute(str,choose + 1,itemStr);
            win = new PeakednessAwardWin(str,function():void
            {
               if(MainData.getInstance().bagData.userBag.checkBagIsFull(curChearr))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("peakedness.54"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,{
                  "type":choose,
                  "difficult":difficult
               });
            },function():void
            {
               var challengeXml:* = XmlManager.mountain_challengeXml.mountain_challenge;
               var levelCost:* = String(challengeXml[0].@goldlRewordCost).split(",");
               var gold:* = levelCost[choose].split("|")[difficult - 1];
               if(MainData.getInstance().userData.gold_num >= gold)
               {
                  if(MainData.getInstance().bagData.userBag.checkBagIsFull(curChearr))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("peakedness.54"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  PopUpCenter.confirmWin2(StringUtil.substitute(Globalization.getString("peakedness.55"),gold),function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,{
                        "type":choose,
                        "difficult":difficult
                     });
                  },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("peakedness.17"),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
               }
            });
            PopUpCenter.addPopUp(Guid.getUID(),win,true,true);
         }
      }
      
      private function setButtonState(param1:Object) : void
      {
         var _loc5_:Object = null;
         this.isHaveStarReward = false;
         this.view.chooseUI.isHavePointReward = false;
         var _loc2_:Object = param1.va_info["starReward"] as Object;
         var _loc3_:Array = this.view.boxWin.getAwardList;
         this.view.boxWin.setdata(_loc2_);
         var _loc4_:int = 0;
         for each(_loc5_ in _loc2_)
         {
            _loc3_[_loc4_].gotoAndStop(1);
            if(_loc5_.canGet != 0)
            {
               this.isHaveStarReward = this.isHaveStarReward || _loc5_.hasGotReward == 0;
            }
            _loc3_[_loc4_].mouseChildren = _loc3_[_loc4_].mouseEnabled = _loc5_.hasGotReward == 0;
            _loc3_[_loc4_]["state"] = 0;
            if(_loc5_.canGet == 1 && _loc5_.hasGotReward == 1)
            {
               _loc3_[_loc4_].gotoAndStop(2);
            }
            if(_loc5_.canGet == 1 && _loc5_.hasGotReward == 0)
            {
               _loc3_[_loc4_].gotoAndPlay(3);
               _loc3_[_loc4_]["state"] = 1;
            }
            _loc4_++;
         }
      }
      
      private function setLevelList(param1:Object) : void
      {
         if(param1)
         {
            this.view.chooseUI.setData(param1.va_info["checkpoint_info"]);
         }
      }
      
      public function get view() : PeakednessMainWindow
      {
         return viewComponent as PeakednessMainWindow;
      }
   }
}

