package copy.ui.copyGroup
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class GroupAssaultPassUI extends UISprite
   {
      
      public var bg:UISkin;
      
      public var bg2:UISkin;
      
      public var title:Label;
      
      public var passTips:Label;
      
      private var _awardContainer:Sprite;
      
      public var bellyLabel:AwardLabelUI;
      
      public var stoneLabel:AwardLabelUI;
      
      public var renownLabel:AwardLabelUI;
      
      public var expLabel:AwardLabelUI;
      
      private var _getItemContainer:Sprite;
      
      private var _lineBg:UISkin;
      
      private var _getItemLabel:Label;
      
      public var itemArr:Array = [];
      
      public var confirmBtn:Button;
      
      public var backBtn:Button;
      
      public function GroupAssaultPassUI()
      {
         var _loc4_:Slot = null;
         super();
         this.bg = UIManager.getUISkin("win_blank");
         this.bg.width = 378;
         this.bg.height = 297;
         this.addChild(this.bg);
         this.bg2 = UIManager.getUISkin("pane_bg");
         this.bg2.x = 10;
         this.bg2.y = 5;
         this.bg2.width = 350;
         this.bg2.height = 250;
         this.addChild(this.bg2);
         this.title = new Label(Globalization.getString("copy.66"),TextFormatLib.format_0xfff5ce_14px,null,true);
         this.title.x = 10;
         this.title.y = 6;
         this.title.autoSize = "center";
         this.title.width = 358;
         this.addChild(this.title);
         this.passTips = new Label(Globalization.getString("copy.65"),TextFormatLib.format_0xFFF600_12px,null,true);
         this.passTips.x = 10;
         this.passTips.y = 100;
         this.passTips.autoSize = "center";
         this.passTips.width = 358;
         this.addChild(this.passTips);
         this._awardContainer = new Sprite();
         this._awardContainer.x = 20;
         this._awardContainer.y = 128;
         this.addChild(this._awardContainer);
         this.bellyLabel = new AwardLabelUI(Globalization.beili);
         this.bellyLabel.x = 43;
         this.bellyLabel.labelValue.text = "96666";
         this._awardContainer.addChild(this.bellyLabel);
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.color = 8322560;
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.color = 16759090;
         this.stoneLabel = new AwardLabelUI(Globalization.getString("Globalization.starStone"),108,32,"label_bg_3char",_loc1_,TextFormatLib.format_0xFFB932_12px);
         this.stoneLabel.x = this.bellyLabel.x + this.bellyLabel.width + 15;
         this.stoneLabel.labelValue.text = "966662";
         this._awardContainer.addChild(this.stoneLabel);
         this.renownLabel = new AwardLabelUI(Globalization.shengwang);
         this.renownLabel.x = this.bellyLabel.x;
         this.renownLabel.y = this.bellyLabel.height + 12;
         this._awardContainer.addChild(this.renownLabel);
         this.expLabel = new AwardLabelUI(Globalization.yueli);
         this.expLabel.x = this.bellyLabel.x + this.bellyLabel.width + 15;
         this.expLabel.y = this.bellyLabel.height + 12;
         this._awardContainer.addChild(this.expLabel);
         this._getItemContainer = new Sprite();
         this._getItemContainer.x = 20;
         this._getItemContainer.y = 192;
         this.addChild(this._getItemContainer);
         this._lineBg = UIManager.getUISkin("text_bg_2");
         this._lineBg.width = 336;
         this._lineBg.height = 56;
         this._getItemContainer.addChild(this._lineBg);
         this._getItemLabel = new Label(Globalization.getString("copy.63"),TextFormatLib.format_Verdana_0xFFB932_12px,null,true);
         this._getItemLabel.x = 45;
         this._getItemLabel.y = (this._lineBg.height - this._getItemLabel.height) / 2;
         this._getItemContainer.addChild(this._getItemLabel);
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            _loc4_ = new Slot();
            _loc4_.x = this._getItemLabel.x + this._getItemLabel.width + 2 + _loc3_ * 69;
            _loc4_.y = 4;
            this._getItemContainer.addChild(_loc4_);
            this.itemArr.push(_loc4_);
            _loc4_.visible = false;
            _loc3_++;
         }
         this.confirmBtn = new Button(Globalization.queding,null,75);
         this.confirmBtn.x = 94;
         this.confirmBtn.y = 256;
         this.addChild(this.confirmBtn);
         this.backBtn = new Button(Globalization.getString("copy.64"),null,75);
         this.backBtn.x = this.confirmBtn.x + this.confirmBtn.width + 36;
         this.backBtn.y = 256;
         this.addChild(this.backBtn);
      }
      
      public function setState(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               this.backBtn.visible = true;
               this.confirmBtn.x = 94;
               break;
            case 1:
               this.backBtn.visible = false;
               this.confirmBtn.x = 150;
         }
      }
      
      public function updateData(param1:Array, param2:Array) : void
      {
         var _loc5_:Slot = null;
         var _loc6_:SlotItem = null;
         if(param1 != null && param1.length != 0)
         {
            this.bellyLabel.labelValue.text = param1[0];
            this.stoneLabel.labelValue.text = param1[1];
            this.renownLabel.labelValue.text = param1[2];
            this.expLabel.labelValue.text = param1[3];
         }
         var _loc3_:int = int(this.itemArr.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this.itemArr[_loc4_];
            if(param2[_loc4_] != null)
            {
               _loc5_.visible = true;
               _loc6_ = new SlotItem();
               _loc6_.item = param2[_loc4_];
               _loc5_.setItem(_loc6_,false,false,false,false);
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc4_++;
         }
      }
   }
}

