package wanted.view
{
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class RankItem extends UISprite
   {
      
      private var _prizeBox:UIBox;
      
      public var _prizeTypeLable:Label;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _prizeDataArr:Array = [];
      
      public var bg:UISkin;
      
      private var SLOT_NUM_MAX:int;
      
      public var prizeLabel:Label;
      
      private var boxWidth:int;
      
      private var boxX:int;
      
      public function RankItem(param1:int, param2:int, param3:int, param4:Boolean = false)
      {
         var _loc6_:Slot = null;
         super();
         if(param4)
         {
            this.bg = UIManager.getUISkin("wantedAwardLBg");
            this.addChild(this.bg);
         }
         this.SLOT_NUM_MAX = param1;
         this.boxWidth = param2;
         this.boxX = param3;
         this._prizeTypeLable = new Label("",TextFormatLib.format_0xFFF600_14px);
         this._prizeTypeLable.x = -15;
         this._prizeTypeLable.y = 15;
         this._prizeTypeLable.autoSize = TextFieldAutoSize.CENTER;
         this._prizeTypeLable.width = 130;
         this.addChild(this._prizeTypeLable);
         this._prizeBox = new UIBox();
         this._prizeBox.x = this.boxX;
         this._prizeBox.y = 3;
         this._prizeBox.lineMaxChildrenNumber = this.SLOT_NUM_MAX;
         this._prizeBox.rowMaxChildrenNumber = 1;
         this._prizeBox.rowSpace = 3;
         this.addChild(this._prizeBox);
         this.prizeLabel = new Label("",TextFormatLib.format_0xFFB932_12px_center,null,false);
         this.prizeLabel.x = 48;
         this.prizeLabel.y = 10;
         this.prizeLabel.width = 70;
         addChild(this.prizeLabel);
         this.prizeLabel.autoSize = "center";
         var _loc5_:int = 0;
         while(_loc5_ < this.SLOT_NUM_MAX)
         {
            _loc6_ = new Slot();
            this._slotArr.push(_loc6_);
            _loc5_++;
         }
      }
      
      private function getItemColorName(param1:int) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         var _loc3_:uint = uint(ItemQualityInfo.getQualityColor(_loc2_.quality));
         var _loc4_:String = "#" + _loc3_.toString(16);
         return "<font color=\'" + _loc4_ + "\'>" + _loc2_.name + "</font>";
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateSlot();
      }
      
      private function updateSlot(param1:int = 6) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Slot = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:SlotTemplete = null;
         while(this._prizeBox.numChildren)
         {
            this._prizeBox.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(this._prizeDataArr.length);
         if(this._prizeDataArr.length > this.SLOT_NUM_MAX)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(this.boxWidth,55,UIManager.getMultiUISkin("arrow_left_small"),UIManager.getMultiUISkin("arrow_right_small"));
               this._horPage.x = this.boxX - 18;
               this._horPage.y = 0;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(this._prizeDataArr.length / this.SLOT_NUM_MAX);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc5_ = int(this._horPage.currentPage);
            _loc6_ = int(this._horPage.totalPage);
            _loc2_ = (_loc5_ - 1) * this.SLOT_NUM_MAX;
            _loc3_ = _loc5_ == _loc6_ ? int(this._prizeDataArr.length) : int(_loc5_ * this.SLOT_NUM_MAX);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         var _loc4_:int = int(MainData.getInstance().groupData.roleModle.level);
         while(_loc2_ < _loc3_)
         {
            _loc7_ = this._slotArr[_loc2_ % this.SLOT_NUM_MAX];
            _loc8_ = this._prizeDataArr[_loc2_];
            _loc9_ = int(_loc8_[0]);
            _loc10_ = int(_loc8_[1]);
            _loc11_ = new SlotTemplete();
            _loc11_.tempID = _loc9_;
            _loc7_.setItem(_loc11_,false,false,false,false);
            _loc7_._itemNum_txt.text = String(_loc10_);
            this._prizeBox.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      public function setPrize(param1:int, param2:int = 6) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc3_:Object = this.prizeOb(param1);
         if(!_loc3_)
         {
            return;
         }
         this._prizeDataArr.length = 0;
         if(_loc3_.reward != null)
         {
            _loc4_ = _loc3_.reward.split(",");
            _loc5_ = int(_loc4_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = _loc4_[_loc6_].split("|");
               this._prizeDataArr.push(_loc7_);
               _loc6_++;
            }
         }
         if(_loc3_.rankTop == _loc3_.rankBottom)
         {
            this._prizeTypeLable.text = _loc3_.rankTop;
         }
         else
         {
            this._prizeTypeLable.text = _loc3_.rankTop + "-" + _loc3_.rankBottom;
         }
         this.updateSlot(param2);
      }
      
      private function prizeOb(param1:int) : Object
      {
         var curid:int = 0;
         var prizeXml:XMLList = null;
         var curObj:Object = null;
         var id:int = param1;
         curid = id;
         prizeXml = XmlManager.wantedRewardXml.children().(@id == curid);
         curObj = new Object();
         curObj.rankTop = int(XmlManager.wantedRewardXml.children().(@id == curid).attribute("rank_top"));
         curObj.rankBottom = int(XmlManager.wantedRewardXml.children().(@id == curid).attribute("rank_bottom"));
         curObj.reward = prizeXml.attribute("reward");
         return curObj;
      }
   }
}

