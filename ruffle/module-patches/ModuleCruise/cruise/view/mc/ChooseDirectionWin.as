package cruise.view.mc
{
   import cruise.manager.CruiseManager;
   import cruise.view.mc.component.ChooseItem;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChooseDirectionWin extends PopUpWindow
   {
      
      public static const NAME:String = "cruise.view.mc.ChooseDirectionWin";
      
      private var _checkBox:CheckBox;
      
      private var _confirmBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _selectItem:ChooseItem;
      
      private var _nodeId:int;
      
      public function ChooseDirectionWin()
      {
         super(352,282,UIManager.getUISkin("win_guide"),false);
         this.setTitleImageData(UIManager.getUISkin("cruiseDirTitle").bitmapData);
         this.initUI();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:ChooseItem = null;
         this._nodeId = int(param1);
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            if(_loc2_ == 2)
            {
               _loc3_ = new ChooseItem(0,0,false);
            }
            else
            {
               _loc3_ = new ChooseItem(this._nodeId,_loc2_,false);
            }
            _loc3_.x = 20 + _loc2_ * 110;
            _loc3_.y = 50;
            pane.addChild(_loc3_);
            _loc3_.addEventListener(CruiseManager.SELECT_DIRECTION,this.onSelectDirection);
            _loc2_++;
         }
      }
      
      private function onSelectDirection(param1:Event) : void
      {
         if(this._selectItem != null)
         {
            this._selectItem.resetBtn();
         }
         this._selectItem = param1.target as ChooseItem;
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 8;
         _loc1_.setSize(330,180);
         pane.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("mystreySail.18"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc2_.x = 8;
         _loc2_.y = 8;
         _loc2_.autoSize = "center";
         _loc2_.width = 330;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("line2");
         _loc3_.width = 324;
         _loc3_.x = 10;
         _loc3_.y = 32;
         pane.addChild(_loc3_);
         this._checkBox = new CheckBox(Globalization.getString("mystreySail.20"),TextFormatLib.format_0xFFB932_12px);
         this._checkBox.x = 86;
         this._checkBox.y = 184;
         pane.addChild(this._checkBox);
         this._confirmBtn = new Button(Globalization.getString("Gl.161"),null,70);
         this._confirmBtn.x = 80;
         this._confirmBtn.y = 206;
         pane.addChild(this._confirmBtn);
         this._confirmBtn.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
         this._cancelBtn = new Button(Globalization.getString("Globalization.38"),null,70);
         this._cancelBtn.x = 192;
         this._cancelBtn.y = 206;
         pane.addChild(this._cancelBtn);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.onCancelClick);
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var costGold:int = 0;
         var userGold:Number = 0;
         var cancelHandler:Function = null;
         var check:Function = null;
         var confirmWin:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         cancelHandler = function():void
         {
            close();
            AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
         };
         check = function():void
         {
            close();
            if(_selectItem.nodeId == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
            }
            else if(userGold == 0 || userGold < costGold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.15"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,_selectItem.nodeId);
            }
            if(_checkBox.isCheck)
            {
               AppFacade.instance.sendNotification(CruiseManager.IS_SEL_SAVE,_checkBox.isCheck);
            }
         };
         if(this._selectItem == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("mystreySail.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         costGold = CruiseManager.getChooseDirectionGold(this._selectItem.nodeId);
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.SELECT_DIRECTION_CRUISE)) || costGold <= 0)
         {
            check();
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.SELECT_DIRECTION_CRUISE,confirmWin.cbAlertAgain.isCheck);
               AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            confirmWin = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowCruiseChoose") as ConfirmSwitchShowWindow;
            confirmWin && (confirmWin.cbAlertAgain.isCheck = false);
            confirmWin = PopUpCenter.confirmSwitchShowWin(this,"CruiseChoose",StringUtil.substitute(Globalization.getString("mystreySail.25"),costGold),check,cancelHandler,0,true);
            (confirmWin.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,clickCheckHandler);
         }
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
         this.close();
      }
   }
}

