package pet.mvc.view.petInfo
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PetSkillNumWin extends PopUpWindow
   {
      
      public static const NAME:String = "PetSkillNumWin";
      
      public var txt_num:Label;
      
      public var icon:Slot;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var sureBtn:Button;
      
      private var canelBtn:Button;
      
      private var hasNum:int;
      
      public var okFun:Function;
      
      public var petId:int;
      
      public var itemID:int;
      
      public function PetSkillNumWin()
      {
         var _loc4_:Label = null;
         super(265,212);
         var _loc1_:Label = new Label(Globalization.getString("petSkillPill.1"),TextFormatLib.format_0xFFF5CE_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 113;
         _loc1_.y = 1;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_19");
         _loc2_.setSize(244,170);
         _loc2_.x = 10;
         _loc2_.y = 30;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("petSkillPill.2"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         _loc3_.x = 53;
         _loc3_.y = 46;
         addChild(_loc3_);
         this.txt_num = new Label("",TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         this.txt_num.x = 177;
         this.txt_num.y = 46;
         addChild(this.txt_num);
         this.icon = new Slot();
         this.icon.x = 105;
         this.icon.y = 70;
         addChild(this.icon);
         _loc4_ = new Label(Globalization.getString("petSkillPill.3"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         _loc4_.x = 40;
         _loc4_.y = 123;
         addChild(_loc4_);
         this._numInput = new TextInput("1",77);
         this._numInput.x = 77;
         this._numInput.y = 123;
         this._numInput.restrict = "0-9";
         addChild(this._numInput);
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         _loc4_ = new Label(Globalization.getString("petSkillPill.4"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         _loc4_.x = 160;
         _loc4_.y = 123;
         addChild(_loc4_);
         this._reduceBtn = new ImgButton(UIManager.getMultiUISkin("minus"));
         this._reduceBtn.x = 184;
         this._reduceBtn.y = 123;
         addChild(this._reduceBtn);
         this._reduceBtn.addEventListener(MouseEvent.CLICK,this.reduceHandler);
         this._addBtn = new ImgButton(UIManager.getMultiUISkin("plus"));
         this._addBtn.x = 210;
         this._addBtn.y = 123;
         addChild(this._addBtn);
         this._addBtn.addEventListener(MouseEvent.CLICK,this.addHandler);
         this.sureBtn = new Button(Globalization.getString("petSkillPill.5"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("btn_normal"));
         this.sureBtn.x = 40;
         this.sureBtn.y = 160;
         addChild(this.sureBtn);
         this.sureBtn.addEventListener(MouseEvent.CLICK,this.sureHandler);
         this.canelBtn = new Button(Globalization.getString("petSkillPill.6"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("btn_normal"));
         this.canelBtn.x = 140;
         this.canelBtn.y = 160;
         addChild(this.canelBtn);
         this.canelBtn.addEventListener(MouseEvent.CLICK,this.canelHandler);
      }
      
      private function sureHandler(param1:MouseEvent) : void
      {
         if(this.hasNum == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSkillPill.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this._numInput.text == "0")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSkillPill.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.okFun && this.okFun(this.petId,this.itemID,int(this._numInput.text));
      }
      
      private function canelHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function addHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.hasNum;
         if(int(this._numInput.text) >= _loc2_)
         {
            return;
         }
         this._numInput.text = String(int(this._numInput.text) + 1);
      }
      
      private function reduceHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.hasNum;
         if(int(this._numInput.text) <= 1)
         {
            return;
         }
         this._numInput.text = String(int(this._numInput.text) - 1);
      }
      
      private function onChangeText(param1:Event) : void
      {
         var _loc2_:int = this.hasNum;
         if(_loc2_ == 0)
         {
            this._numInput.text = String(1);
            return;
         }
         if(int(this._numInput.text) >= _loc2_)
         {
            this._numInput.text = String(_loc2_);
         }
         else
         {
            this._numInput.text = String(int(this._numInput.text));
         }
      }
      
      override public function show(param1:Object) : void
      {
         this.petId = param1.petId;
         this.okFun = param1.func;
         this.hasNum = MainData.getInstance().bagData.userBag.numItems(this.itemID);
         this.txt_num.text = this.hasNum.toString();
         var _loc2_:SlotTemplete = new SlotTemplete();
         _loc2_.tempID = this.itemID;
         this.icon.setItem(_loc2_,false,false,false,false);
         this.icon._itemNum_txt.text = this.hasNum.toString();
      }
   }
}

