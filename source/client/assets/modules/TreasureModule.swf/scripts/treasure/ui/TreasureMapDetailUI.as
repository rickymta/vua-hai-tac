package treasure.ui
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.treasure.Treasure;
   import game.xmlParsers.treasure.TreasureManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.infoMC.MoneyInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class TreasureMapDetailUI extends Sprite
   {
      
      public var ico:Icon;
      
      public var bellyLabel:MoneyInfo;
      
      public var prestigeLabel:MoneyInfo;
      
      public var slotsRef:Array;
      
      public var lblTreasureMapName:Label;
      
      private var itemsContainer:Sprite;
      
      public function TreasureMapDetailUI()
      {
         var _loc4_:UISkin = null;
         super();
         var _loc1_:TextFormat = new TextFormat(null,12,16759090,null,null,null,null,null,"left");
         this.itemsContainer = new Sprite();
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.width = 515;
         _loc2_.height = 120;
         _loc2_.x = 10;
         _loc2_.y = 10;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("image_bg");
         _loc3_.width = 85;
         _loc3_.height = 85;
         _loc3_.x = 35;
         _loc3_.y = 35;
         this.addChild(_loc3_);
         this.lblTreasureMapName = new Label("",TextFormatLib.format_0xffb932_12px_center,null,false);
         this.lblTreasureMapName.width = 85;
         this.lblTreasureMapName.y = 35;
         this.lblTreasureMapName.x = 35;
         addChild(this.lblTreasureMapName);
         this.ico = new Icon();
         this.ico.x = 37;
         this.ico.y = 56;
         addChild(this.ico);
         this.bellyLabel = new MoneyInfo(Globalization.beili,_loc1_);
         this.bellyLabel.x = 130;
         this.bellyLabel.y = 45;
         addChild(this.bellyLabel);
         this.prestigeLabel = new MoneyInfo(Globalization.shengwang,_loc1_);
         this.prestigeLabel.x = 130;
         this.prestigeLabel.y = 70;
         addChild(this.prestigeLabel);
         this.slotsRef = new Array();
         var _loc5_:uint = 0;
         while(_loc5_ < 4)
         {
            this.addItems(50 * _loc5_,0);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            this.addItems(50 * _loc5_,50);
            _loc5_++;
         }
         this.itemsContainer.x = 290;
         this.itemsContainer.y = 20;
         addChild(this.itemsContainer);
         var _loc6_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc6_.width = 95;
         _loc6_.height = 28;
         this.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.cangbaotujiangli,TextFormatLib.format_0xEBCE82_12px_center);
         _loc7_.x = 1;
         _loc7_.y = 5;
         addChild(_loc7_);
      }
      
      private function addItems(param1:int, param2:int) : void
      {
         var _loc3_:Slot = new Slot();
         _loc3_.x = param1;
         _loc3_.y = param2;
         _loc3_.visible = false;
         this.itemsContainer.addChild(_loc3_);
         this.slotsRef.push(_loc3_);
      }
      
      private function hideAllSlot() : void
      {
         var _loc1_:Slot = null;
         for each(_loc1_ in this.slotsRef)
         {
            _loc1_.visible = false;
         }
      }
      
      public function setContent(param1:int) : void
      {
         var _loc3_:IBasicInterface = null;
         var _loc4_:Slot = null;
         var _loc5_:SlotTemplete = null;
         var _loc2_:Treasure = TreasureManager.getTreasure(param1);
         this.lblTreasureMapName.text = _loc2_.name;
         this.bellyLabel.setTxt(_loc2_.belly.toString());
         this.prestigeLabel.setTxt(_loc2_.prestige.toString());
         this.ico.setData(UrlManager.getTreasureMapUrl(_loc2_.icoUrl));
         this.hideAllSlot();
         var _loc6_:uint = uint(_loc2_.itemIds.length);
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc2_.itemIds[_loc7_];
            _loc4_ = this.slotsRef[_loc7_] as Slot;
            _loc4_.setItem(_loc5_,false,false,false,false);
            _loc4_.visible = true;
            _loc7_++;
         }
      }
   }
}

