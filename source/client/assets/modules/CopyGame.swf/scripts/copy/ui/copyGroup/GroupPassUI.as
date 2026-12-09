package copy.ui.copyGroup
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class GroupPassUI extends UISprite
   {
      
      private var _awardContainer:Sprite;
      
      public var bellyLabel:AwardLabelUI;
      
      public var stoneLabel:AwardLabelUI;
      
      public var renownLabel:AwardLabelUI;
      
      public var expLabel:AwardLabelUI;
      
      private var _dropItemContainer:Sprite;
      
      private var _dropLabelBg:UISkin;
      
      private var _dropLabel:Label;
      
      public var itemArr:Array = [];
      
      private var _lineBg:UISkin;
      
      private var _confirmBtn:Button;
      
      public function GroupPassUI()
      {
         var _loc4_:GetItemDescUI = null;
         super();
         this._awardContainer = new Sprite();
         this._awardContainer.x = 20;
         this.addChild(this._awardContainer);
         this.bellyLabel = new AwardLabelUI(Globalization.beili,144);
         this.bellyLabel.labelValue.text = "96666";
         this._awardContainer.addChild(this.bellyLabel);
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.color = 8322560;
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.color = 16759090;
         this.stoneLabel = new AwardLabelUI(Globalization.getString("Globalization.starStone"),108,32,"label_bg_3char",_loc1_,TextFormatLib.format_0xFFB932_12px);
         this.stoneLabel.x = this.bellyLabel.width + 15;
         this.stoneLabel.labelValue.text = "966662";
         this._awardContainer.addChild(this.stoneLabel);
         this.renownLabel = new AwardLabelUI(Globalization.shengwang,144);
         this.renownLabel.y = this.bellyLabel.height + 12;
         this._awardContainer.addChild(this.renownLabel);
         this.expLabel = new AwardLabelUI(Globalization.yueli,144);
         this.expLabel.x = this.bellyLabel.width + 15;
         this.expLabel.y = this.bellyLabel.height + 12;
         this._awardContainer.addChild(this.expLabel);
         this._dropItemContainer = new Sprite();
         this._dropItemContainer.y = 56;
         this.addChild(this._dropItemContainer);
         this._lineBg = UIManager.getUISkin("text_bg_2");
         this._lineBg.width = 349;
         this._lineBg.height = 85;
         this._lineBg.y = 12;
         this._dropItemContainer.addChild(this._lineBg);
         this._dropLabelBg = UIManager.getUISkin("title_bg_2");
         this._dropLabelBg.width = 68;
         this._dropItemContainer.addChild(this._dropLabelBg);
         this._dropLabel = new Label(Globalization.getString("copy.67"),TextFormatLib.format_0xEBCE82_12px_center);
         this._dropLabel.x = 6;
         this._dropLabel.y = 2;
         this._dropItemContainer.addChild(this._dropLabel);
         var _loc3_:int = 0;
         while(_loc3_ < 5)
         {
            _loc4_ = new GetItemDescUI();
            _loc4_.y = 27;
            _loc4_.x = 22 + _loc3_ * 62;
            this._dropItemContainer.addChild(_loc4_);
            this.itemArr.push(_loc4_);
            _loc4_.visible = false;
            _loc3_++;
         }
         this._confirmBtn = new Button(Globalization.queding,TextFormatLib.format_Verdana_0xFFB932_12px,75);
         this._confirmBtn.x = (this.width - this._confirmBtn.width) / 2;
         this._confirmBtn.y = 160;
         this._confirmBtn.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addChild(this._confirmBtn);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("confirm"));
      }
      
      public function updateData(param1:Array, param2:Array) : void
      {
         var _loc5_:SlotTemplete = null;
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
            if(param2[_loc4_] != null)
            {
               this.itemArr[_loc4_].visible = true;
               _loc5_ = new SlotTemplete();
               _loc5_.tempID = param2[_loc4_].itemTemId;
               this.itemArr[_loc4_].itemSlot.setItem(_loc5_,false,false,false,false);
               if(param2[_loc4_].descText != null)
               {
                  this.itemArr[_loc4_].itemDropDesc.text = param2[_loc4_].descText;
                  this.itemArr[_loc4_].updateDescLocation();
               }
               else
               {
                  this.itemArr[_loc4_].itemDropDesc.text = "";
               }
            }
            else
            {
               this.itemArr[_loc4_].visible = false;
            }
            _loc4_++;
         }
      }
   }
}

