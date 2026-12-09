package MVC.view
{
   import MVC.model.TeamWarDataProxy;
   import MVC.view.resultWindow.DuoRenZuDui;
   import MVC.view.resultWindow.GongHuiZhan;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.WindowModel;
   import netADT.WarSenceBattleListADT;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class WarOverMediator extends Mediator
   {
      
      public static const NAME:String = "WarOverMediator";
      
      private var endType:int;
      
      public const WINDOW_NAME:String = "WarOverWindow";
      
      private var clickButtonQuit:Boolean;
      
      private var _fallCurPage:int;
      
      private var _fallTotalPage:int;
      
      private var _gainItems:Array;
      
      public function WarOverMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NOTIFACATION_NAMES.TEAM_WAR_SHOW_OVER_UI,NOTIFACATION_NAMES.TEAM_WAR_REMOVE_OVER_UI];
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function getViewComponent() : Object
      {
         var _loc1_:TeamWarDataProxy = null;
         var _loc2_:Object = null;
         if(this.viewComponent == null)
         {
            _loc1_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
            if(!_loc1_)
            {
               throw new Error("WarOverMediator,TeamWarDataProxy  is null ::bug id : 2012-3-27 15:43:21");
            }
            this.endType = _loc1_.battleList.wartype;
            if(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL)
            {
               _loc2_ = new GongHuiZhan();
            }
            else
            {
               _loc2_ = new DuoRenZuDui();
            }
            this.setViewComponent(_loc2_);
         }
         return this.viewComponent;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NOTIFACATION_NAMES.TEAM_WAR_SHOW_OVER_UI:
               this.refreshUIData();
               break;
            case NOTIFACATION_NAMES.TEAM_WAR_REMOVE_OVER_UI:
               this.removeWindow();
         }
      }
      
      public function showResult(param1:Boolean) : BitmapData
      {
         var _loc2_:BitmapData = null;
         var _loc3_:UISkin = null;
         if(param1)
         {
            _loc3_ = UIManager.getUISkin("gongfangshengli");
         }
         else
         {
            _loc3_ = UIManager.getUISkin("shoufangshengli");
         }
         _loc2_ = _loc3_.bitmapData;
         _loc3_ && (_loc2_);
         return _loc2_;
      }
      
      private function removeWindow() : void
      {
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         var _loc2_:WindowModel = this.getViewComponent() as WindowModel;
         _loc2_ = this.getViewComponent() as WindowModel;
         if(_loc2_)
         {
            if(PopUpCenter.containsWin(this.WINDOW_NAME))
            {
               PopUpCenter.removePopUp(this.WINDOW_NAME);
            }
            if(!(_loc2_ is GongHuiZhan))
            {
               (_loc2_ as DuoRenZuDui).replayeButton.removeEventListener(MouseEvent.CLICK,this.handleReplay);
               (_loc2_ as DuoRenZuDui).quitButton.removeEventListener(MouseEvent.CLICK,this.handleQuit);
            }
            this.setViewComponent(null);
         }
      }
      
      private function refreshUIData() : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Slot = null;
         var _loc8_:Object = null;
         var _loc9_:SlotTemplete = null;
         this.clickButtonQuit = false;
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         var _loc2_:WindowModel = this.getViewComponent() as WindowModel;
         var _loc3_:WarMediator = AppFacade.instance.retrieveMediator(WarMediator.NAME) as WarMediator;
         if(Boolean(_loc2_) && Boolean(_loc3_))
         {
            _loc3_.stopWar();
            if(PopUpCenter.containsWin(this.WINDOW_NAME))
            {
               PopUpCenter.removePopUp(this.WINDOW_NAME);
            }
            PopUpCenter.addPopUp(this.WINDOW_NAME,_loc2_,true,true);
            if(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL)
            {
               DisplayHelper.removeFromStage((_loc2_ as GongHuiZhan).resultMC);
               (_loc2_ as GongHuiZhan).resultMC = this.getResultMC(_loc1_.battleList.result);
               (_loc2_ as GongHuiZhan).resultMC.x = 185;
               (_loc2_ as GongHuiZhan).resultMC.y = 30;
               (_loc2_ as GongHuiZhan).addChild((_loc2_ as GongHuiZhan).resultMC);
               (_loc2_ as GongHuiZhan).replayeButton.addEventListener(MouseEvent.CLICK,this.handleReplay);
               (_loc2_ as GongHuiZhan).quitButton.addEventListener(MouseEvent.CLICK,this.handleQuit);
               (_loc2_ as GongHuiZhan).closeHander = this.onWindowClocse;
               (_loc2_ as GongHuiZhan).attackerNameValue.text = _loc1_.battleList.teamAName;
               (_loc2_ as GongHuiZhan).underAttackerNameValue.text = _loc1_.battleList.teamBName;
               (_loc2_ as GongHuiZhan).gainWeiWangValue.text = _loc1_.battleExtraData.prestige + "";
               (_loc2_ as GongHuiZhan).gainGongXianValue.text = _loc1_.battleExtraData.contribute + "";
               if(_loc1_.battleList.result)
               {
                  (_loc2_ as GongHuiZhan).resultValue.text = Globalization.getString("battle.14");
               }
               else
               {
                  (_loc2_ as GongHuiZhan).resultValue.text = Globalization.getString("battle.13");
               }
            }
            else
            {
               DisplayHelper.removeFromStage((_loc2_ as DuoRenZuDui).resultMC);
               (_loc2_ as DuoRenZuDui).resultMC = this.getResultMC(_loc1_.battleList.result);
               (_loc2_ as DuoRenZuDui).resultMC.x = 185;
               (_loc2_ as DuoRenZuDui).resultMC.y = 30;
               (_loc2_ as DuoRenZuDui).addChild((_loc2_ as DuoRenZuDui).resultMC);
               (_loc2_ as DuoRenZuDui).replayeButton.addEventListener(MouseEvent.CLICK,this.handleReplay);
               (_loc2_ as DuoRenZuDui).quitButton.addEventListener(MouseEvent.CLICK,this.handleQuit);
               (_loc2_ as DuoRenZuDui).closeHander = this.onWindowClocse;
               (_loc2_ as DuoRenZuDui).arrowLeft.addEventListener(MouseEvent.CLICK,this.onLeftArrowHandler);
               (_loc2_ as DuoRenZuDui).arrowRight.addEventListener(MouseEvent.CLICK,this.onRightArrowHandler);
               this._gainItems = _loc1_.battleExtraData.gainItem;
               _loc4_ = (_loc2_ as DuoRenZuDui).itemSlotArr;
               _loc5_ = 0;
               _loc6_ = int(this._gainItems.length);
               (_loc2_ as DuoRenZuDui).arrowLeft.visible = false;
               (_loc2_ as DuoRenZuDui).arrowRight.visible = false;
               this._fallCurPage = 1;
               this._fallTotalPage = Math.ceil(_loc6_ / 4);
               if(this._fallTotalPage > 1)
               {
                  (_loc2_ as DuoRenZuDui).arrowRight.visible = true;
               }
               for each(_loc7_ in _loc4_)
               {
                  if(this._gainItems != null && this._gainItems[_loc5_] != null)
                  {
                     _loc8_ = this._gainItems[_loc5_];
                     _loc9_ = new SlotTemplete();
                     _loc9_.tempID = _loc8_.item_template_id;
                     if(Boolean(_loc8_.item_num) && _loc8_.item_num > 0)
                     {
                        _loc9_.num = _loc8_.item_num;
                     }
                     else
                     {
                        _loc9_.num = 1;
                     }
                     _loc7_.setItem(_loc9_,false,false,false);
                  }
                  else
                  {
                     _loc7_.clearInfo();
                  }
                  _loc5_++;
               }
               (_loc2_ as DuoRenZuDui).gainExperienceValue.text = _loc1_.battleExtraData.experience + "";
               (_loc2_ as DuoRenZuDui).attackerGainPrestige.text = _loc1_.battleExtraData.exp + "";
               (_loc2_ as DuoRenZuDui).attackerNameValue.text = _loc1_.battleList.teamAName;
               (_loc2_ as DuoRenZuDui).underAttackerNameValue.text = _loc1_.battleList.teamBName;
               if(_loc1_.battleList.result)
               {
                  (_loc2_ as DuoRenZuDui).resultValue.text = Globalization.getString("battle.14");
               }
               else
               {
                  (_loc2_ as DuoRenZuDui).resultValue.text = Globalization.getString("battle.13");
               }
            }
         }
         if(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL)
         {
            return;
         }
      }
      
      private function getResultMC(param1:Boolean) : MovieClip
      {
         var _loc2_:Class = null;
         if(param1)
         {
            _loc2_ = getDefinitionByName("attackerTeamWin") as Class;
         }
         else
         {
            _loc2_ = getDefinitionByName("defenseTeamWin") as Class;
         }
         return new _loc2_() as MovieClip;
      }
      
      private function onWindowClocse() : void
      {
         if(!this.clickButtonQuit)
         {
            this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_REQUEST_END);
         }
      }
      
      protected function handleQuit(param1:MouseEvent) : void
      {
         this.clickButtonQuit = true;
         this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_REQUEST_END);
      }
      
      protected function handleReplay(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.clickButtonQuit = true;
         this.sendNotification(NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION);
      }
      
      private function onLeftArrowHandler(param1:MouseEvent) : void
      {
         if(this._fallTotalPage == 1)
         {
            return;
         }
         var _loc2_:WindowModel = this.getViewComponent() as WindowModel;
         --this._fallCurPage;
         if(this._fallCurPage > 1)
         {
            this._fallCurPage;
         }
         (_loc2_ as DuoRenZuDui).arrowLeft.visible = true;
         (_loc2_ as DuoRenZuDui).arrowRight.visible = true;
         if(this._fallCurPage == 1)
         {
            (_loc2_ as DuoRenZuDui).arrowLeft.visible = false;
         }
         this.switchArrow();
      }
      
      private function onRightArrowHandler(param1:MouseEvent) : void
      {
         if(this._fallTotalPage == 1)
         {
            return;
         }
         var _loc2_:WindowModel = this.getViewComponent() as WindowModel;
         ++this._fallCurPage;
         if(this._fallCurPage >= this._fallTotalPage)
         {
            this._fallTotalPage;
         }
         else
         {
            this._fallCurPage;
         }
         (_loc2_ as DuoRenZuDui).arrowLeft.visible = true;
         (_loc2_ as DuoRenZuDui).arrowRight.visible = true;
         if(this._fallCurPage == this._fallTotalPage)
         {
            (_loc2_ as DuoRenZuDui).arrowRight.visible = false;
         }
         this.switchArrow();
      }
      
      private function switchArrow() : void
      {
         var _loc6_:Object = null;
         var _loc7_:SlotTemplete = null;
         var _loc1_:WindowModel = this.getViewComponent() as WindowModel;
         var _loc2_:int = (this._fallCurPage - 1) * 4;
         var _loc3_:int = this._fallCurPage * 4;
         var _loc4_:int = int(this._gainItems.length);
         var _loc5_:int = _loc2_;
         while(_loc5_ < _loc3_)
         {
            if(_loc5_ >= _loc4_)
            {
               (_loc1_ as DuoRenZuDui).itemSlotArr[_loc5_ % 4].visible = false;
            }
            else
            {
               (_loc1_ as DuoRenZuDui).itemSlotArr[_loc5_ % 4].visible = true;
               _loc6_ = this._gainItems[_loc5_];
               _loc7_ = new SlotTemplete();
               _loc7_.tempID = _loc6_.item_template_id;
               if(Boolean(_loc6_.item_num) && _loc6_.item_num > 0)
               {
                  _loc7_.num = _loc6_.item_num;
               }
               else
               {
                  _loc7_.num = 1;
               }
               (_loc1_ as DuoRenZuDui).itemSlotArr[_loc5_ % 4].setItem(_loc7_,false,false,false);
            }
            _loc5_++;
         }
      }
   }
}

