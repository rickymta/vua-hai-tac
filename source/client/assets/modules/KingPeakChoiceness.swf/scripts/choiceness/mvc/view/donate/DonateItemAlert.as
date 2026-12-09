package choiceness.mvc.view.donate
{
   import flash.events.MouseEvent;
   import game.items.ItemQualityInfo;
   import game.items.framework.templates.Template_BaseItem;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DonateItemAlert extends PopUpWindow
   {
      
      public static const NAME:String = "DonateItemAlert";
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _okFn:Function;
      
      private var _cancelFn:Function;
      
      private var donateText:Label;
      
      public var sp:UISprite;
      
      private var _data:Object;
      
      private var num:int;
      
      private var scro:ScrollPane;
      
      private var donateNum:int;
      
      public function DonateItemAlert(param1:Function = null, param2:Function = null)
      {
         super(297,330,UIManager.getUISkin("win_guide"));
         this.closeBtnVisible = false;
         title = Globalization.getString("devilFruit.8");
         pane.x += 5;
         pane.y -= 10;
         var _loc3_:Label = new Label(Globalization.getString("devilFruit.9"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc3_.x = 15;
         _loc3_.y = 37;
         addChild(_loc3_);
         this._okFn = param1;
         this._cancelFn = param2;
         var _loc4_:UISkin = UIManager.getUISkin("group_bg");
         _loc4_.setSize(277,151);
         _loc4_.y = 35;
         pane.addChild(_loc4_);
         this.scro = new ScrollPane(277,138);
         this.scro.x = 17;
         this.scro.y = 66;
         this.addChild(this.scro);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(247,65);
         _loc5_.x = 23;
         _loc5_.y = 220;
         addChild(_loc5_);
         this.donateText = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.donateText.x = 32;
         this.donateText.y = 222;
         this.donateText.width = 240;
         this.donateText.wordWrap = true;
         this.donateText.multiline = true;
         addChild(this.donateText);
         this._okBtn = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this._okBtn.x = 34;
         this._okBtn.y = 265;
         pane.addChild(this._okBtn);
         this._okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this._cancelBtn = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this._cancelBtn.x = 167;
         this._cancelBtn.y = 265;
         pane.addChild(this._cancelBtn);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.doCancel);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:DonateItemTxt = null;
         this._data = param1;
         this.num = 0;
         this.donateNum = 0;
         for each(_loc5_ in param1)
         {
            _loc6_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc5_.slotItem.item.quality));
            _loc7_ = StringUtil.substitute(Globalization.getString("devilFruit.10"),_loc6_,_loc5_.slotItem.item.name,String(_loc5_.num));
            if(SlotItem(_loc5_.slotItem).item.template is Template_BaseItem)
            {
               _loc2_ = int(Template_BaseItem(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
               _loc3_ = int(Template_BaseItem(SlotItem(_loc5_.slotItem).item.template).addPeakFightDonate);
            }
            _loc8_ = new DonateItemTxt();
            _loc8_.txtMsg.htmlText = _loc7_;
            _loc8_.y += _loc4_;
            _loc8_.donateNum.htmlText = StringUtil.substitute("{0}人气度",_loc2_ * _loc5_.num);
            _loc8_.donateNum.x = _loc8_.txtMsg.x + _loc8_.txtMsg.textWidth + 5;
            this.scro.addToPane(_loc8_);
            this.num += _loc2_ * _loc5_.num;
            this.donateNum += _loc3_ * _loc5_.num;
            _loc4_ += _loc8_.txtMsg.textHeight;
         }
         this.donateText.htmlText = StringUtil.substitute(Globalization.getString("peakFightRank.2"),this.num,this.donateNum);
         this.x = 605;
         this.y = 195;
      }
      
      private function doCancel(param1:MouseEvent) : void
      {
         this._cancelFn && this._cancelFn();
         close();
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         if(this._data)
         {
            _loc2_ = [];
            for each(_loc3_ in this._data)
            {
               _loc4_ = [_loc3_.slotItem.item.itemTemplateID,_loc3_.num];
               _loc2_.push(_loc4_);
            }
         }
         this._okFn && this._okFn(_loc2_,this.num);
         close();
      }
   }
}

import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;

class DonateItemTxt extends UISprite
{
   
   public var txtMsg:Label;
   
   public var donateNum:Label;
   
   public function DonateItemTxt()
   {
      super();
      this.txtMsg = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
      this.txtMsg.x = 0;
      this.txtMsg.width = 120;
      addChild(this.txtMsg);
      this.donateNum = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
      this.donateNum.x = 135;
      this.donateNum.width = 100;
      addChild(this.donateNum);
   }
}
