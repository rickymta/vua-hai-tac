package game.modules.donateItem.win
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.donateItem.manager.DonateItemManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DonateItemBuyWin extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.donateItem.win.DonateItemBuyWin";
      
      private var _surplusNumLabel:Label;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _costLableValue:Label;
      
      private var _unitGold:int;
      
      private var _okBtn:Button;
      
      private var _surplusNum:int;
      
      public function DonateItemBuyWin()
      {
         super(270,220);
         this.isLive = false;
         this.title = Globalization.getString("towerfight.59");
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._unitGold = DonateItemManager.getAddItemCost();
         var _loc1_:UISkin = UIManager.getUISkin("train_bg");
         _loc1_.setSize(240,145);
         _loc1_.x = 8;
         pane.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("AllBlue.61"),TextFormatLib.format_0xffed89_14px);
         _loc2_.x = 80;
         _loc2_.y = 10;
         pane.addChild(_loc2_);
         this._reduceBtn = new ImgButton(UIManager.getMultiUISkin("minus"));
         this._reduceBtn.x = 60;
         this._reduceBtn.y = 42;
         pane.addChild(this._reduceBtn);
         this._numInput = new TextInput("",74);
         this._numInput.x = 90;
         this._numInput.y = 41;
         this._numInput.restrict = "0-9";
         pane.addChild(this._numInput);
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         this._addBtn = new ImgButton(UIManager.getMultiUISkin("plus"));
         this._addBtn.x = 170;
         this._addBtn.y = 42;
         pane.addChild(this._addBtn);
         this._costLableValue = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._costLableValue.y = 82;
         this._costLableValue.width = 254;
         this._costLableValue.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(this._costLableValue);
         this._surplusNumLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this._surplusNumLabel.y = 108;
         this._surplusNumLabel.width = 254;
         this._surplusNumLabel.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(this._surplusNumLabel);
         this._okBtn = new Button(Globalization.queding,null,78);
         this._okBtn.x = 93;
         this._okBtn.y = 145;
         pane.addChild(this._okBtn);
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function onChangeText(param1:Event) : void
      {
         var _loc2_:int = MainData.getInstance().userData.gold_num;
         var _loc3_:int = Math.floor(_loc2_ / this._unitGold);
         _loc3_ = _loc3_ >= this._surplusNum ? this._surplusNum : _loc3_;
         if(_loc3_ == 0)
         {
            this._numInput.text = String(1);
            return;
         }
         if(int(this._numInput.text) >= _loc3_)
         {
            this._numInput.text = String(_loc3_);
         }
         else
         {
            this._numInput.text = String(int(this._numInput.text));
         }
         this.updateCost(int(this._numInput.text));
      }
      
      private function updateCost(param1:int) : void
      {
         var _loc2_:int = param1 * this._unitGold;
         this._costLableValue.htmlText = StringUtil.substitute(Globalization.getString("AllBlue.64"),_loc2_,param1);
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = MainData.getInstance().userData.gold_num;
         var _loc4_:int = Math.floor(_loc3_ / this._unitGold);
         _loc4_ = _loc4_ >= this._surplusNum ? this._surplusNum : _loc4_;
         switch(_loc2_)
         {
            case this._addBtn:
               if(int(this._numInput.text) >= _loc4_)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) + 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._reduceBtn:
               if(int(this._numInput.text) <= 1)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) - 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._okBtn:
               if(int(this._numInput.text) <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.61"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._surplusNum <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.62"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc5_ = MainData.getInstance().userData.gold_num;
               if(_loc5_ < this._unitGold)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Gl.25"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_ALLBLUE_DONATE_ITEM_BUY,int(this._numInput.text));
               this.close();
         }
      }
      
      override public function show(param1:Object) : void
      {
         this._surplusNum = int(param1);
         this._surplusNumLabel.htmlText = StringUtil.substitute(Globalization.getString("AllBlue.63"),this._surplusNum);
      }
   }
}

