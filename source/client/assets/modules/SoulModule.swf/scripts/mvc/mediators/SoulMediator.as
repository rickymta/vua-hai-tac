package mvc.mediators
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.user.view.soulTransfer.HeroSoulTransferMainWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mvc.commands.SoulCommand;
   import mvc.proxys.Soul;
   import mvc.proxys.SoulProxy;
   import mvc.view.ConvertWindow;
   import mvc.view.SoulInfo;
   import mvc.view.SoulSelectPanel;
   import mvc.view.SoulWindow;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   
   public class SoulMediator extends Mediator
   {
      
      public static const NAME:String = "SoulMediator";
      
      private var _viewComponent:SoulWindow;
      
      private const BELLYGENERATE:int = 0;
      
      private const GOLDGENERATE:int = 1;
      
      private const GROWGOLD:int = 2;
      
      private const GROWMAX:int = 3;
      
      private const GROWBELLY:int = 1;
      
      private var _rate:int;
      
      private var _convertWin:ConvertWindow;
      
      private var _convertCount:int;
      
      private var _canClick:Boolean = true;
      
      private var soulProxy:SoulProxy;
      
      public function SoulMediator(param1:SoulWindow = null)
      {
         this._viewComponent = param1;
         super(NAME,this._viewComponent);
         this._convertWin = new ConvertWindow();
         this._convertWin.convertMc.submitBtn.addEventListener(MouseEvent.CLICK,this.onConvertOKBtnClickHandler);
         this._convertWin.convertGreenMc.submitBtn.addEventListener(MouseEvent.CLICK,this.onConvertGreenBtnClickHandler);
         this._viewComponent.maxGrowBtn.addEventListener(MouseEvent.CLICK,this.onMaxGrowBtnClickHandler);
         this._viewComponent.goldGrowBtn.addEventListener(MouseEvent.CLICK,this.onGoldGrowBtnClickHandler);
         this._viewComponent.bellyGrowBtn.addEventListener(MouseEvent.CLICK,this.onBellyGrowBtnClickHandler);
         this._viewComponent.convertBtn.addEventListener(MouseEvent.CLICK,this.onConvertBtnClickHandler);
         this._viewComponent.goldGenerateBtn.addEventListener(MouseEvent.CLICK,this.onGoldGenerateClickHandler);
         this._viewComponent.bellyGenerateBtn.addEventListener(MouseEvent.CLICK,this.onBellyGenerateClickHandler);
         this._viewComponent.soulGenerateBtn.addEventListener(MouseEvent.CLICK,this.onSoulGenerateClickHandler);
         this._viewComponent.receiveBtn.addEventListener(MouseEvent.CLICK,this.onReceiveBtnClickHandler);
         this._viewComponent.gradeBtn.addEventListener(MouseEvent.CLICK,this.gradeHandler);
         this._viewComponent.soulInfoBtn.addEventListener(MouseEvent.CLICK,this.onSoulInfoClickHandler);
         this._viewComponent.reincarnationBtn.addEventListener(MouseEvent.CLICK,this.onReincarnationBtnClickHandler);
         this._viewComponent.closeBtn.addEventListener(MouseEvent.CLICK,this.onExitBtnClickHandler);
         this._viewComponent.formatBtn.addEventListener(MouseEvent.CLICK,this.onFormatBtnClickHandler);
         this._viewComponent.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartnerClickHandler);
         this._viewComponent.showHandler = this.showHandler;
         this._viewComponent.closeHandler = this.closeHandler;
      }
      
      private function gradeHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SOUL_LEVELUPSOUL);
      }
      
      private function onStartSoulHandler(param1:BaseEvent) : void
      {
         var _loc2_:Object = param1.data;
         sendNotification(NoticeConst.CS_SOUL_ALL,_loc2_);
      }
      
      private function onSoulGenerateClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:SoulSelectPanel = null;
         if(PopUpCenter.containsWin(HeroSoulTransferMainWindow.NAME))
         {
            PopUpCenter.removePopUp(HeroSoulTransferMainWindow.NAME);
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Close));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Close));
         var _loc4_:Soul = this.soulProxy.getSoulInfo();
         var _loc5_:int = Math.floor((MainData.getInstance().groupData.roleModle.level - 70) / 5) + 5;
         _loc5_ = _loc5_ > 12 ? 12 : _loc5_;
         _loc5_ = _loc5_ + _loc4_.belly_accum;
         var _loc6_:int = int(MainData.getInstance().userData.vip);
         var _loc7_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc8_:XMLList = XmlManager.getXml("vip").children();
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_.length())
         {
            if(String(_loc8_[_loc9_].@fastSoul).split("|")[0] == 1)
            {
               _loc2_ = _loc9_;
               _loc3_ = int(String(_loc8_[_loc9_].@fastSoul).split("|")[1]);
               break;
            }
            _loc9_++;
         }
         if(_loc6_ >= _loc2_ || _loc7_ >= _loc3_)
         {
            if(_loc4_.belly_num < _loc5_)
            {
               _loc10_ = new SoulSelectPanel();
               PopUpCenter.addPopUp(SoulSelectPanel.NAME,_loc10_,true,true,_loc5_ - _loc4_.belly_num);
               _loc10_.addEventListener(SoulSelectPanel.STARTSOUL,this.onStartSoulHandler);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("SoulM.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("SoulW.106"),_loc2_,_loc3_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onFormatBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Formation);
         _loc2_.action = ModuleParams.act_Open;
         if(PopUpCenter.containsWin(_loc2_.moduleName))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function onPartnerClickHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open,0));
      }
      
      private function closeHandler() : void
      {
         MainData.getInstance().userData.unBindSetter("_blueSoul",this.freshBlueSoul);
         MainData.getInstance().userData.unBindSetter("_purpleSoul",this.freshPurpleSoul);
         MainData.getInstance().userData.unBindSetter("_greenSoul",this.freshGreenSoul);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         MainData.getInstance().userData.bindSetter("_blueSoul",this.freshBlueSoul);
         MainData.getInstance().userData.bindSetter("_purpleSoul",this.freshPurpleSoul);
         MainData.getInstance().userData.bindSetter("_greenSoul",this.freshGreenSoul);
         AppFacade.instance.sendNotification(NoticeConst.SOUL_INFO);
      }
      
      private function freshGreenSoul(param1:int) : void
      {
         this.setSoulCount(MainData.getInstance().userData._blueSoul,MainData.getInstance().userData._purpleSoul,MainData.getInstance().userData._greenSoul);
      }
      
      private function freshBlueSoul(param1:int) : void
      {
         this.setSoulCount(MainData.getInstance().userData._blueSoul,MainData.getInstance().userData._purpleSoul,MainData.getInstance().userData._greenSoul);
      }
      
      private function freshPurpleSoul(param1:int) : void
      {
         this.setSoulCount(MainData.getInstance().userData._blueSoul,MainData.getInstance().userData._purpleSoul,MainData.getInstance().userData._greenSoul);
      }
      
      private function onMaxGrowBtnClickHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(MainData.getInstance().userData.gold_num >= XmlManager.juhunXML.juhun.(@id == 3).@gold)
         {
            if(!this._canClick)
            {
               return;
            }
            this._canClick = false;
            this.sendNotification(NoticeConst.SOUL_SOULGROW,this.GROWMAX);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","SoulM.0"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onGoldGrowBtnClickHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(MainData.getInstance().userData.gold_num >= XmlManager.juhunXML.juhun.(@id == 2).@gold)
         {
            if(!this._canClick)
            {
               return;
            }
            this._canClick = false;
            this.sendNotification(NoticeConst.SOUL_SOULGROW,this.GROWGOLD);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","SoulM.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onBellyGrowBtnClickHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(MainData.getInstance().userData.belly_num >= XmlManager.juhunXML.juhun.(@id == 1).@belly)
         {
            if(!this._canClick)
            {
               return;
            }
            this._canClick = false;
            this.sendNotification(NoticeConst.SOUL_SOULGROW,this.GROWBELLY);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","SoulM.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onConvertBtnClickHandler(param1:MouseEvent) : void
      {
         this._convertWin.convertMc.setConvertValue(this._rate,MainData.getInstance().userData._blueSoul,MainData.getInstance().userData._purpleSoul);
         this._convertWin.convertGreenMc.setConvertValue(MainData.getInstance().userData._greenSoul);
         PopUpCenter.addPopUp(ConvertWindow.NAME,this._convertWin,true,true);
      }
      
      private function onConvertGreenBtnClickHandler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
         {
            if(!this._canClick)
            {
               return;
            }
            this._canClick = false;
            this._convertCount = int(this._convertWin.convertGreenMc.inputTxt.text);
            this.sendNotification(NoticeConst.CS_SOUL_GREENCONVERT,this._convertCount);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.beibaolanbuzu,
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function onConvertOKBtnClickHandler(param1:MouseEvent) : void
      {
         if(!this._canClick)
         {
            return;
         }
         this._canClick = false;
         this._convertCount = int(this._convertWin.convertMc.inputTxt.text);
         this.sendNotification(NoticeConst.SOUL_CONVERT,this._convertCount);
      }
      
      private function onGoldGenerateClickHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(HeroSoulTransferMainWindow.NAME))
         {
            PopUpCenter.removePopUp(HeroSoulTransferMainWindow.NAME);
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Close));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Close));
         if(MainData.getInstance().userData.gold_num >= int(this._viewComponent.generateGoldTxt.text))
         {
            if(!this._canClick)
            {
               return;
            }
            this._canClick = false;
            this.sendNotification(NoticeConst.SOUL_GENERATE,[this.GOLDGENERATE,int(this._viewComponent.generateGoldTxt.text)]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","SoulM.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onBellyGenerateClickHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(HeroSoulTransferMainWindow.NAME))
         {
            PopUpCenter.removePopUp(HeroSoulTransferMainWindow.NAME);
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Close));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Close));
         var _loc2_:Soul = this.soulProxy.getSoulInfo();
         var _loc3_:int = Math.floor((MainData.getInstance().groupData.roleModle.level - 70) / 5) + 5;
         _loc3_ = _loc3_ > 12 ? 12 : _loc3_;
         _loc3_ += _loc2_.belly_accum;
         if(_loc2_.belly_num < _loc3_)
         {
            if(MainData.getInstance().userData.belly_num >= int(this._viewComponent.generateBellyTxt.text))
            {
               if(!this._canClick)
               {
                  return;
               }
               this._canClick = false;
               this.sendNotification(NoticeConst.SOUL_GENERATE,[this.BELLYGENERATE,int(this._viewComponent.generateBellyTxt.text)]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","SoulM.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","SoulM.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onReceiveBtnClickHandler(param1:MouseEvent) : void
      {
         if(!this._canClick)
         {
            return;
         }
         this._canClick = false;
         this.sendNotification(NoticeConst.SOUL_RECEIVE);
      }
      
      private function onExitBtnClickHandler(param1:MouseEvent) : void
      {
         if(!this._canClick)
         {
            return;
         }
         this._canClick = false;
         if(PopUpCenter.containsWin(HeroSoulTransferMainWindow.NAME))
         {
            PopUpCenter.removePopUp(HeroSoulTransferMainWindow.NAME);
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Close));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Close));
         GameScene.closeScene(GameScene.MODULE_SOUL);
      }
      
      private function onReincarnationBtnClickHandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this.sendNotification(NoticeConst.UI_SOUL_TRNASFER_MAIN_WINDOW);
         }
      }
      
      private function onSoulInfoClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:SoulInfo = new SoulInfo();
         PopUpCenter.addPopUp(SoulInfo.NAME,_loc2_,true,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SOUL_SOULGROW,NoticeConst.SC_SOUL_CONVERT,NoticeConst.SC_SOUL_RECEIVE,NoticeConst.SC_SOUL_GENERATE,NoticeConst.SC_SOUL_INFO,NoticeConst.STAGE_RESIZE,NoticeConst.SC_SOUL_ALL,NoticeConst.SC_SOUL_LEVELUPSOUL,NoticeConst.SC_SOUL_GREEN_CONVERT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SOUL_SOULGROW:
               this._canClick = true;
               this._viewComponent.setGrowValues((_loc2_ as Soul).va_soul);
               break;
            case NoticeConst.SC_SOUL_CONVERT:
               this._canClick = true;
               MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul - this._convertCount * this._rate;
               MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul + this._convertCount;
               this._convertWin.convertMc.setConvertValue(this._rate,MainData.getInstance().userData._blueSoul,MainData.getInstance().userData._purpleSoul);
               this._convertWin.convertGreenMc.setConvertValue(MainData.getInstance().userData._greenSoul);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","SoulM.7",[this._convertCount]),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               break;
            case NoticeConst.SC_SOUL_GREEN_CONVERT:
               this._canClick = true;
               _loc3_ = XmlManager.zaohunXml.elements()[0];
               _loc4_ = int(String(_loc3_.@exchangeRate).split("|")[0]);
               MainData.getInstance().userData._greenSoul = MainData.getInstance().userData._greenSoul - this._convertCount * _loc4_;
               this._convertWin.convertGreenMc.setConvertValue(MainData.getInstance().userData._greenSoul);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","expeditionWorld.103",[this._convertCount]),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               break;
            case NoticeConst.SC_SOUL_RECEIVE:
               this._canClick = true;
               if(MainData.getInstance().userData._blueSoul == (_loc2_ as Array)[0] && MainData.getInstance().userData._purpleSoul == (_loc2_ as Array)[1] && MainData.getInstance().userData._greenSoul == (_loc2_ as Array)[2])
               {
                  this._viewComponent.setInfoValues();
                  this._viewComponent.setGenerateInfo(this.soulProxy.getSoulInfo());
                  return;
               }
               MainData.getInstance().userData._blueSoul = (_loc2_ as Array)[0];
               MainData.getInstance().userData._purpleSoul = (_loc2_ as Array)[1];
               MainData.getInstance().userData._greenSoul = (_loc2_ as Array)[2];
               this._viewComponent.ReceiveResult();
               this._viewComponent.setInfoValues();
               this._viewComponent.setGenerateInfo(this.soulProxy.getSoulInfo());
               break;
            case NoticeConst.SC_SOUL_ALL:
               this._viewComponent.setGenerateInfo(this.soulProxy.getSoulInfo());
               break;
            case NoticeConst.SC_SOUL_GENERATE:
               this._canClick = true;
               this._viewComponent.setGenerateValues(_loc2_ as Array);
               break;
            case NoticeConst.SC_SOUL_INFO:
               this._canClick = true;
               this._rate = (_loc2_ as Soul).convert_rate;
               MainData.getInstance().userData._blueSoul = (_loc2_ as Soul).blueSoul;
               MainData.getInstance().userData._purpleSoul = (_loc2_ as Soul).purpleSoul;
               MainData.getInstance().userData._greenSoul = (_loc2_ as Soul).greenSoul;
               this._viewComponent.setInfoValues((_loc2_ as Soul).va_soul);
               this._viewComponent.setGenerateInfo(this.soulProxy.getSoulInfo());
               this._viewComponent.setLevelUpData(this.soulProxy.getSoulInfo());
               break;
            case NoticeConst.SC_SOUL_LEVELUPSOUL:
               this._viewComponent.setLevelUpData(this.soulProxy.getSoulInfo());
               break;
            case NoticeConst.STAGE_RESIZE:
               this._viewComponent.resize();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
      
      private function setSoulCount(param1:int, param2:int, param3:int) : void
      {
         this._viewComponent.setSoulCount(param1,param2,param3);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(SoulProxy.NAME))
         {
            facade.registerProxy(new SoulProxy());
         }
         this.soulProxy = facade.retrieveProxy(SoulProxy.NAME) as SoulProxy;
         facade.registerCommand(NoticeConst.SOUL_SOULGROW,SoulCommand);
         facade.registerCommand(NoticeConst.SOUL_CONVERT,SoulCommand);
         facade.registerCommand(NoticeConst.CS_SOUL_GREENCONVERT,SoulCommand);
         facade.registerCommand(NoticeConst.SOUL_GENERATE,SoulCommand);
         facade.registerCommand(NoticeConst.SOUL_RECEIVE,SoulCommand);
         facade.registerCommand(NoticeConst.SOUL_INFO,SoulCommand);
         facade.registerCommand(NoticeConst.CS_SOUL_ALL,SoulCommand);
         facade.registerCommand(NoticeConst.CS_SOUL_LEVELUPSOUL,SoulCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.SOUL_SOULGROW);
         facade.removeCommand(NoticeConst.SOUL_CONVERT);
         facade.removeCommand(NoticeConst.SOUL_GENERATE);
         facade.removeCommand(NoticeConst.SOUL_RECEIVE);
         facade.removeCommand(NoticeConst.SOUL_INFO);
         facade.removeCommand(NoticeConst.CS_SOUL_LEVELUPSOUL);
         facade.removeCommand(NoticeConst.CS_SOUL_GREENCONVERT);
      }
   }
}

