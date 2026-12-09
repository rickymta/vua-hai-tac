package card.mediator
{
   import card.mc.HeroPanel;
   import card.proxy.CardFormationProxy;
   import card.view.CardFormation;
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.formation.commands.FormationCommands;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.FormationPersonSlot;
   import mmo.ui.control.slot.PersonSlot;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class CardFormationMediator extends PirateMediator
   {
      
      public static const NAME:String = "card.mediator.CardFormationMediator";
      
      private var heroList:Array;
      
      private var formationHeroList:Array;
      
      private var formations:Array;
      
      private var timer:Timer;
      
      private var startTime:Number = 0;
      
      private var endTime:Number;
      
      private var isReady:Boolean;
      
      private var otherReady:Boolean;
      
      public function CardFormationMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.formations = [];
         this.formationHeroList = [];
         this.heroList = [];
         CardFormation(param1).showHander = this.showHandler;
         CardFormation(param1).group.addEventListener("addHeroFormation",this.addHeroFormationHandler);
         CardFormation(param1).group.addEventListener("updateHeroFormation",this.updateHeroFormationHandler);
         CardFormation(param1).group.addEventListener("underHeroFormation",this.underFormationHandler);
         CardFormation(param1).group.addEventListener("seeHeroInfo",this.seeHeroInfoHandler);
         CardFormation(param1).heroMc.addEventListener("seeHeroInfo",this.seeCarHeroInfoHandler);
         CardFormation(param1).heroMc.addEventListener("underHeroFormation",this.underFormationHandler);
         HeroPanel(param1.heroMc).addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
         HeroPanel(param1.heroMc).addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
      }
      
      private function seeCarHeroInfoHandler(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(_loc2_ != 0)
         {
            openModule(ModuleName.CARDHEROINFO,false,_loc2_,false);
         }
      }
      
      private function seeHeroInfoHandler(param1:DataEvent) : void
      {
         var _loc2_:int = int(this.formations[int(param1.data)]);
         if(_loc2_ != 0)
         {
            openModule(ModuleName.CARDHEROINFO,false,_loc2_,false);
         }
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         CardFormation(viewComponent).group.setDragState(FormationPersonSlot.STATE_OPEN);
      }
      
      private function startDragHandler(param1:Event) : void
      {
         CardFormation(viewComponent).group.setDragState();
      }
      
      private function underFormationHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!CardFormation(viewComponent).btn_ready.visible)
         {
            return;
         }
         if(this.isDefaultOnFormation(int(param1.data)))
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.formations.length)
         {
            if(this.formations[_loc2_] == int(param1.data))
            {
               this.formations[_loc2_] = 0;
               break;
            }
            _loc2_++;
         }
         CardFormation(viewComponent).group.setData(this.formations);
         CardFormation(viewComponent).heroMc.addIconForFormationHero(this.formations);
      }
      
      private function updateHeroFormationHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!CardFormation(viewComponent).btn_ready.visible)
         {
            return;
         }
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:int = int(param1.data.split("_")[1]);
         var _loc4_:String = this.formations[_loc2_];
         var _loc5_:String = this.formations[_loc3_];
         this.formations[_loc3_] = _loc4_;
         this.formations[_loc2_] = _loc5_;
         CardFormation(viewComponent).group.setData(this.formations);
         CardFormation(viewComponent).heroMc.addIconForFormationHero(this.formations);
      }
      
      private function addHeroFormationHandler(param1:DataEvent) : void
      {
         var _loc5_:int = 0;
         param1.stopImmediatePropagation();
         if(!CardFormation(viewComponent).btn_ready.visible)
         {
            return;
         }
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:int = int(param1.data.split("_")[1]);
         var _loc4_:int = 0;
         while(_loc4_ < this.formations.length)
         {
            if(this.formations[_loc4_] == _loc3_)
            {
               break;
            }
            _loc4_++;
         }
         if(_loc4_ == _loc2_)
         {
            return;
         }
         _loc5_ = int(this.formations[_loc2_]);
         if(this.isDefaultOnFormation(_loc5_))
         {
            return;
         }
         if(_loc5_ == 0 && this.isFromationFull(_loc3_))
         {
            return;
         }
         if(_loc4_ < this.formations.length)
         {
            this.formations[_loc4_] = _loc5_;
         }
         this.formations[_loc2_] = _loc3_;
         CardFormation(viewComponent).group.setData(this.formations);
         CardFormation(viewComponent).heroMc.addIconForFormationHero(this.formations);
      }
      
      private function isFromationFull(param1:int, param2:Boolean = true) : Boolean
      {
         var _loc3_:* = 1;
         var _loc4_:int = 0;
         while(_loc4_ < 9)
         {
            if(this.formations[_loc4_] != 0 && param1 != this.formations[_loc4_])
            {
               _loc3_++;
            }
            _loc4_++;
         }
         if(_loc3_ > 5)
         {
            CardFormation(viewComponent).group.setDragState(FormationPersonSlot.STATE_OPEN);
            param2 && sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardFormation.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         return false;
      }
      
      private function isDefaultOnFormation(param1:int) : Boolean
      {
         return param1 != 0 && this.formationHeroList.indexOf(param1) != -1;
      }
      
      private function showHandler(param1:Object) : void
      {
         var i:int;
         var mc:MovieClip = null;
         var data:Object = param1;
         this.isReady = false;
         this.endTime = TimeManager.setTimezoneOffset(data.prepareTime * 1000).time;
         this.startTime = TimeManager.getInstance().getTime();
         this.changeTimerHandler(null);
         this.formationHeroList = data.formationHeroes as Array;
         this.heroList = this.formationHeroList.concat(data.heroes as Array);
         this.formations = [];
         i = 0;
         while(i < 9)
         {
            if(this.formationHeroList[i])
            {
               this.formations[i] = this.formationHeroList[i];
            }
            else
            {
               this.formations[i] = 0;
            }
            i++;
         }
         CardFormation(viewComponent).group.setData(this.formations);
         CardFormation(viewComponent).heroMc.setData(this.heroList);
         CardFormation(viewComponent).btn_ready.addEventListener(MouseEvent.CLICK,this.readyHandler);
         this.timer = new Timer(500);
         this.timer.addEventListener(TimerEvent.TIMER,this.changeTimerHandler);
         this.timer.start();
         CardFormation(viewComponent).txt_first.visible = true;
         if(data.first)
         {
            mc = AssetManager.getMc("card.GetFirstFightMC");
            CardFormation(viewComponent).txt_first.text = Globalization.getString("cardFormation.10");
         }
         else
         {
            mc = AssetManager.getMc("card.NotGetFirstFightMC");
            CardFormation(viewComponent).txt_first.text = Globalization.getString("cardFormation.11");
         }
         mc.addFrameScript(mc.totalFrames - 1,function overHandler():void
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
            mc = null;
         });
         mc.x = Core.stgW / 2 + 10;
         mc.y = (Core.stgH - mc.height) / 2;
         Core.mainView.addChild(mc);
      }
      
      private function changeTimerHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = this.endTime - TimeManager.getInstance().getTime();
         if(Math.floor(_loc2_ / 1000) <= 0)
         {
            this.readyOK();
            this.timer && this.timer.stop();
            CardFormation(viewComponent).mc_cd.text = "";
            return;
         }
         if(!this.isReady && _loc2_ < 1500)
         {
            CardFormation(viewComponent).btn_ready.removeEventListener(MouseEvent.CLICK,this.readyHandler);
            sendNotification(NoticeConst.CS_CARDFORMATION_READY,this.getCardsByHtids(this.formations));
         }
         CardFormation(viewComponent).mc_cd.text = Math.ceil(_loc2_ / 1000).toString();
      }
      
      private function readyHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         CardFormation(viewComponent).txt_first.visible = false;
         if(this.isFromationFull(-1,false))
         {
            CardFormation(viewComponent).btn_ready.removeEventListener(MouseEvent.CLICK,this.readyHandler);
            sendNotification(NoticeConst.CS_CARDFORMATION_READY,this.getCardsByHtids(this.formations));
         }
         else
         {
            PopUpCenter.confirmWin(Globalization.getString("cardFormation.5"),function okHandler():void
            {
               CardFormation(viewComponent).btn_ready.removeEventListener(MouseEvent.CLICK,readyHandler);
               sendNotification(NoticeConst.CS_CARDFORMATION_READY,getCardsByHtids(formations));
            },null,0,true);
         }
      }
      
      private function getCardsByHtids(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:int = int(param1.length);
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = int(param1[_loc4_]);
            if(_loc5_ != 0)
            {
               _loc3_[_loc4_] = int(HeroDataUtil.getElementPropertyById(_loc5_).@cardid);
            }
            else
            {
               _loc3_[_loc4_] = 0;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_CARDFORMATION_READY,FormationCommands);
         facade.registerProxy(new CardFormationProxy());
      }
      
      override public function onRemove() : void
      {
         this.timer && this.timer.stop();
         facade.removeCommand(NoticeConst.CS_CARDFORMATION_READY);
         this.timer.removeEventListener(TimerEvent.TIMER,this.changeTimerHandler);
         this.timer = null;
         facade.removeProxy(CardFormationProxy.NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CARDFORMATION_READY,NoticeConst.STAGE_RESIZE,NoticeConst.SC_CARDFORMATION_OPPREADY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_CARDFORMATION_READY:
               this.readyOK();
               this.isReady = true;
               CardFormationProxy(facade.retrieveProxy(CardFormationProxy.NAME)).mySelfReady();
               if(this.otherReady)
               {
                  return;
               }
               CardFormation(viewComponent).setReady();
               break;
            case NoticeConst.STAGE_RESIZE:
               CardFormation(viewComponent).x = (Core.stgW - 462) / 2;
               CardFormation(viewComponent).y = (Core.stgH - 470) / 2;
               break;
            case NoticeConst.SC_CARDFORMATION_OPPREADY:
               this.otherReady = true;
               this.isReady && CardFormation(viewComponent).removeState();
         }
      }
      
      private function readyOK() : void
      {
         CardFormation(viewComponent).btn_ready.visible = false;
         var _loc1_:UISkin = UIManager.getUISkin("card_ready");
         _loc1_.x = 192;
         _loc1_.y = 346;
         CardFormation(viewComponent).addChild(_loc1_);
      }
   }
}

