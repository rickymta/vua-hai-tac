package teamconquest.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import teamconquest.proxy.TeamConquestProxy;
   import teamconquest.view.TeamConquestAddViewCountWindow;
   import util.Globalization;
   
   public class TeamConquestAddViewCountMediator extends PirateMediator
   {
      
      public static const NAME:String = "TeamConquestAddViewCountMediator";
      
      private var _ui:TeamConquestAddViewCountWindow;
      
      private var index:int;
      
      private var addType:int;
      
      public function TeamConquestAddViewCountMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._ui = param2 as TeamConquestAddViewCountWindow;
         this._ui.showHander = this.showHander;
         this._ui.okBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onOkBtn);
         this._ui.cancleBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onCancleBtn);
      }
      
      protected function onInputChange(param1:Event) : void
      {
         this.onChange();
      }
      
      protected function onOkBtn(param1:MouseEvent) : void
      {
         var batchInputValue:int = 0;
         var needGold:int = 0;
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var event:MouseEvent = param1;
         var go:Function = function():void
         {
            if(addType == 0)
            {
               sendNotification(NoticeConst.CS_TEAM_CONQUEST_ADD_VIEW_COUNT,{
                  "count":int(batchInputValue),
                  "gold":needGold
               });
            }
            else
            {
               sendNotification(NoticeConst.CS_TEAM_CONQUEST_ADD_MATCH_COUNT,{
                  "count":int(batchInputValue),
                  "gold":needGold
               });
            }
         };
         _check = function():void
         {
            proxy.needNotAlertAddCost = (pop.cbAlertAgain as SwitchButton).isCheck;
         };
         batchInputValue = this.correctionValue(this._ui.addInput.text);
         var np:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         needGold = this.countNeedGold(batchInputValue);
         if(MainData.getInstance().userData.gold_num < needGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("experienceplate.20"),needGold),
               "point":np
            });
            return;
         }
         if(!this.proxy.needNotAlertAddCost)
         {
            pop = PopUpCenter.confirmSwitchShowWin(Core.popContainer,"TeamConquestAddView",StringUtil.substitute(Globalization.getString("TeamConquest.20"),needGold),function():void
            {
               go();
            },null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            setTimeout(function():void
            {
               pop && Core.popContainer.addChild(pop);
            },100);
         }
         else
         {
            go();
         }
      }
      
      private function countNeedGold(param1:int) : int
      {
         var _loc2_:Array = this.addType == 0 ? XmlManager.teamConquest.elements()[0].@viewGold.toString().split("|") : XmlManager.teamConquest.elements()[0].@rematchingGold.toString().split("|");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         var _loc5_:int = this.addType == 0 ? this.proxy.hadAddedViewCount : this.proxy.hadAddedRemathchingCount;
         var _loc6_:int = param1 + _loc5_;
         var _loc7_:int = 0;
         var _loc8_:int = _loc5_;
         while(_loc8_ < _loc6_)
         {
            _loc7_ += _loc8_ < _loc3_ ? int(_loc2_[_loc8_]) : int(_loc2_[_loc3_ - 1]);
            _loc8_++;
         }
         return _loc7_;
      }
      
      protected function get proxy() : TeamConquestProxy
      {
         return facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
      }
      
      protected function onCancleBtn(param1:MouseEvent) : void
      {
         this._ui.close();
      }
      
      private function showHander(param1:* = null) : void
      {
         this.addType = param1.type;
         if(this.addType == 0)
         {
            this._ui.titleLabel2.text = Globalization.getString("TeamConquest.15");
         }
         else
         {
            this._ui.titleLabel2.text = Globalization.getString("TeamConquest.16");
         }
         this._ui.addEventListener(Event.ENTER_FRAME,this.onInputChange);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT:
               this._ui.close();
               break;
            case NoticeConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT:
               this._ui.close();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT,NoticeConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT];
      }
      
      override public function onRemove() : void
      {
         this._ui.removeEventListener(Event.ENTER_FRAME,this.onInputChange);
         this._ui = null;
         super.onRemove();
      }
      
      private function onChange() : void
      {
         this._ui.addInput.text = String(this.correctionValue(this._ui.addInput.text));
         this._ui.costValueLabel.text = this.countNeedGold(int(this._ui.addInput.text)).toString();
      }
      
      private function correctionValue(param1:String) : int
      {
         return Math.min(100,Math.max(1,int(param1)));
      }
   }
}

