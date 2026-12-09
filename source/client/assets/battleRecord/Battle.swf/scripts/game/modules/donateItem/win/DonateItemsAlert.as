package game.modules.donateItem.win
{
   import flash.events.MouseEvent;
   import game.items.ItemQualityInfo;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Mounts;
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
   
   public class DonateItemsAlert extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.donateItem.win.DonateItemsAlert";
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _okFn:Function;
      
      private var _cancelFn:Function;
      
      private var donateText:Label;
      
      private var _data:Object;
      
      private var _num:int;
      
      private var _scro:ScrollPane;
      
      public var sp:UISprite;
      
      public function DonateItemsAlert(param1:Function = null, param2:Function = null)
      {
         super(280,330,UIManager.getUISkin("win_guide"));
         this.closeBtnVisible = false;
         title = Globalization.getString("AllBlue.56");
         pane.x += 5;
         pane.y -= 10;
         var _loc3_:Label = new Label(Globalization.getString("AllBlue.57"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc3_.x = 15;
         _loc3_.y = 37;
         addChild(_loc3_);
         this._okFn = param1;
         this._cancelFn = param2;
         var _loc4_:UISkin = UIManager.getUISkin("group_bg");
         _loc4_.setSize(263,151);
         _loc4_.y = 35;
         pane.addChild(_loc4_);
         this._scro = new ScrollPane(252,138);
         this._scro.x = 17;
         this._scro.y = 66;
         this.addChild(this._scro);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(247,43);
         _loc5_.x = 10;
         _loc5_.y = 224;
         addChild(_loc5_);
         this.donateText = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.donateText.x = 15;
         this.donateText.y = 225;
         this.donateText.width = 240;
         this.donateText.wordWrap = true;
         this.donateText.multiline = true;
         addChild(this.donateText);
         this._okBtn = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this._okBtn.x = 34;
         this._okBtn.y = 255;
         pane.addChild(this._okBtn);
         this._okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this._cancelBtn = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this._cancelBtn.x = 154;
         this._cancelBtn.y = 255;
         pane.addChild(this._cancelBtn);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.doCancel);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:DonateItemTxt = null;
         this._data = param1;
         this._num = 0;
         for each(_loc4_ in param1)
         {
            _loc5_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc4_.slotItem.item.quality));
            _loc6_ = StringUtil.substitute(Globalization.getString("devilFruit.10"),_loc5_,_loc4_.slotItem.item.name,String(_loc4_.num));
            if(SlotItem(_loc4_.slotItem).item.template is Template_Fish)
            {
               _loc2_ = Template_Fish(SlotItem(_loc4_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc4_.slotItem).item.template is Template_Equipment)
            {
               _loc2_ = Template_Equipment(SlotItem(_loc4_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc4_.slotItem).item.template is Template_BaseItem)
            {
               _loc2_ = Template_BaseItem(SlotItem(_loc4_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc4_.slotItem).item.template is Template_DirectUse)
            {
               _loc2_ = Template_DirectUse(SlotItem(_loc4_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc4_.slotItem).item.template is Template_Mounts)
            {
               _loc2_ = Template_Mounts(SlotItem(_loc4_.slotItem).item.template).allblueDonateScore;
            }
            _loc7_ = new DonateItemTxt();
            _loc7_.txtMsg.htmlText = _loc6_;
            _loc7_.y += _loc3_;
            _loc7_.donateNum.htmlText = StringUtil.substitute(Globalization.getString("AllBlue.48"),_loc2_ * _loc4_.num);
            this._scro.addToPane(_loc7_);
            this._num += _loc2_ * _loc4_.num;
            _loc3_ += _loc7_.txtMsg.textHeight;
         }
         this.donateText.htmlText = StringUtil.substitute(Globalization.getString("AllBlue.41"),this._num);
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
         var _loc4_:Object = null;
         if(this._data)
         {
            _loc2_ = [];
            for each(_loc3_ in this._data)
            {
               _loc4_ = {
                  "id":_loc3_.slotItem.item.item_id,
                  "num":_loc3_.num
               };
               _loc2_.push(_loc4_);
            }
         }
         this._okFn && this._okFn(_loc2_,this._num);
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
      this.txtMsg.x = 5;
      this.txtMsg.width = 120;
      addChild(this.txtMsg);
      this.donateNum = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
      this.donateNum.x = 135;
      this.donateNum.width = 100;
      addChild(this.donateNum);
   }
}
