package game.modules.getPrize
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GetPrizeUI extends UISprite
   {
      
      public static const GET_PRIZE:String = "GetReward";
      
      private var _titleBg:UISkin;
      
      private var _title1:Label;
      
      private var _title2:Label;
      
      private var _star:UISkin;
      
      private var _typeContainer:Sprite;
      
      private var _bellyType:GetPrizeTypeUI;
      
      private var _goldType:GetPrizeTypeUI;
      
      private var _renownType:GetPrizeTypeUI;
      
      private var _experienceType:GetPrizeTypeUI;
      
      private var _itemBg:UISkin;
      
      private var _itemContainer:Sprite;
      
      private var _getBtn:Button;
      
      public function GetPrizeUI()
      {
         super();
         this._titleBg = UIManager.getUISkin("areaBack");
         this._titleBg.width = 350;
         this._titleBg.height = 25;
         this._titleBg.y = 11;
         this.addChild(this._titleBg);
         this._star = UIManager.getUISkin("star");
         this._star.x = 350 - this._star.width >> 1;
         this._star.y = 11;
         this.addChild(this._star);
         this._title1 = new Label("",TextFormatLib.format_0x00A8FF_12px);
         this._title1.y = 13;
         this.addChild(this._title1);
         this._title2 = new Label(Globalization.getString("copyPrize.17"),TextFormatLib.format_0x00A8FF_12px);
         this._title2.x = this._star.x + this._star.width;
         this._title2.y = 13;
         this.addChild(this._title2);
         this._typeContainer = new Sprite();
         this._typeContainer.x = 20;
         this._typeContainer.y = 60;
         this.addChild(this._typeContainer);
         this._bellyType = new GetPrizeTypeUI(Globalization.getString("copyPrize.18"));
         this._typeContainer.addChild(this._bellyType);
         this._goldType = new GetPrizeTypeUI(Globalization.getString("copyPrize.19"));
         this._goldType.x = 160;
         this._typeContainer.addChild(this._goldType);
         this._renownType = new GetPrizeTypeUI(Globalization.getString("copyPrize.20"));
         this._renownType.y = 32;
         this._typeContainer.addChild(this._renownType);
         this._experienceType = new GetPrizeTypeUI(Globalization.getString("copyPrize.21"));
         this._experienceType.x = 160;
         this._experienceType.y = 32;
         this._typeContainer.addChild(this._experienceType);
         this._itemBg = UIManager.getUISkin("group_bg");
         this._itemBg.x = 14;
         this._itemBg.y = 132;
         this._itemBg.width = 323;
         this._itemBg.height = 73;
         this.addChild(this._itemBg);
         this._itemContainer = new Sprite();
         this._itemContainer.x = 25;
         this._itemContainer.y = 144;
         this.addChild(this._itemContainer);
         this._getBtn = new Button(Globalization.getString("copyPrize.22"),null,76);
         this._getBtn.x = 350 - this._getBtn.width >> 1;
         this._getBtn.y = 206;
         this.addChild(this._getBtn);
      }
      
      public function setRewardInfo(param1:Object, param2:int, param3:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         this._title1.text = StringUtil.substitute(Globalization.getString("copyPrize.23"),param1.needStar);
         this._title1.x = this._star.x - this._title1.width;
         this._bellyType.typeValue.text = param1.belly.toString();
         this._goldType.typeValue.text = param1.gold.toString();
         this._renownType.typeValue.text = param1.renown.toString();
         this._experienceType.typeValue.text = param1.exp.toString();
         this.clearAllChild(this._itemContainer);
         if(param1.itemId.length != 0)
         {
            _loc4_ = int(param1.itemId.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = new Slot();
               _loc6_.x = _loc5_ * 64;
               _loc7_ = new SlotTemplete();
               _loc7_.tempID = param1.itemId[_loc5_].split("|")[0];
               _loc7_.num = param1.itemId[_loc5_].split("|")[1];
               _loc6_.setItem(_loc7_,false,false,false,false);
               this._itemContainer.addChild(_loc6_);
               _loc5_++;
            }
         }
         if(param2 < param1.needStar)
         {
            this._getBtn.mouseEnabled = false;
            this._getBtn.filters = [FilterLib.enbaleFilter];
            this._getBtn.text = Globalization.getString("copyPrize.22");
         }
         else if(param3)
         {
            this._getBtn.mouseEnabled = true;
            this._getBtn.addEventListener(MouseEvent.CLICK,this.getPrizeHandler);
            this._getBtn.filters = [];
            this._getBtn.text = Globalization.getString("copyPrize.22");
         }
         else
         {
            this._getBtn.mouseEnabled = false;
            this._getBtn.filters = [FilterLib.enbaleFilter];
            this._getBtn.text = Globalization.getString("copyPrize.24");
         }
      }
      
      public function setGetRewardBtn() : void
      {
         this._getBtn.mouseEnabled = false;
         this._getBtn.filters = [FilterLib.enbaleFilter];
         this._getBtn.text = Globalization.getString("copyPrize.24");
      }
      
      private function getPrizeHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(GetPrizeUI.GET_PRIZE));
      }
   }
}

