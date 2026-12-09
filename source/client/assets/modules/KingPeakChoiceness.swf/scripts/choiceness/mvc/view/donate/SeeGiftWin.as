package choiceness.mvc.view.donate
{
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SeeGiftWin extends PopUpWindow
   {
      
      public static const NAME:String = "choiceness.mvc.view.donate.SeegiftWin";
      
      private var _data:Object;
      
      private var _scroll:ScrollPane;
      
      private var _box:UIBox;
      
      public function SeeGiftWin()
      {
         super(550,360);
         setTitleImageData(AssetManager.getImgData("title_myGift"));
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         addChild(_loc1_);
         _loc1_.x = 7;
         _loc1_.y = 32;
         _loc1_.setSize(396 + 140,314);
         this._box = new UIBox();
         this._box.lineMaxChildrenNumber = 1;
         this._box.lineSpace = 5;
         this._scroll = new ScrollPane(385 + 140,300);
         addChild(this._scroll);
         this._scroll.x = 12;
         this._scroll.y = 40;
         this._scroll.addToPane(this._box);
      }
      
      override public function show(param1:Object) : void
      {
         this.setData(param1);
         this.x = 475;
         this.y = 160;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         var _loc5_:Label = null;
         var _loc6_:IBasicInterface = null;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         var _loc9_:Label = null;
         var _loc10_:IBasicInterface = null;
         var _loc11_:String = null;
         if(param1)
         {
            this._data = param1;
            while(this._box.numChildren)
            {
               this._box.removeChildAt(0);
            }
            _loc2_ = [];
            _loc3_ = [];
            if(param1.advance.length > 0)
            {
               for each(_loc4_ in param1.advance)
               {
                  _loc5_ = new Label("",TextFormatLib.format_0x00FF00_12px);
                  _loc6_ = ItemManager.getInstance().getItemTemplate(String(_loc4_.item_template));
                  _loc7_ = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc6_.quality)) + "\">" + _loc6_.name + "</font>";
                  _loc5_.htmlText = StringUtil.substitute(Globalization.getString("peakFightRank.58"),_loc4_.uname + "." + _loc4_.servername,_loc7_,_loc4_.num,_loc4_.addnum);
                  this._box.addChild(_loc5_);
               }
            }
            if(param1.normal.length > 0)
            {
               for each(_loc8_ in param1.normal)
               {
                  _loc9_ = new Label("",TextFormatLib.format_0x00FF00_12px);
                  _loc10_ = ItemManager.getInstance().getItemTemplate(String(_loc8_.item_template));
                  _loc11_ = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc10_.quality)) + "\">" + _loc10_.name + "</font>";
                  _loc9_.htmlText = StringUtil.substitute(Globalization.getString("peakFightRank.58"),_loc8_.uname + "." + _loc8_.servername,_loc11_,_loc8_.num,_loc8_.addnum);
                  this._box.addChild(_loc9_);
               }
            }
            this._box.refresh();
            this._scroll.updateUI();
         }
      }
      
      override public function get width() : Number
      {
         return 550;
      }
      
      override public function get height() : Number
      {
         return 360;
      }
   }
}

