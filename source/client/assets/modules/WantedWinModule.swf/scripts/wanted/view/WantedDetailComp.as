package wanted.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class WantedDetailComp extends PopUpWindow
   {
      
      public static const NAME:String = "WantedDetailComp";
      
      private var nameLb:Label;
      
      private var valueLb:Label;
      
      private var maxLb:Label;
      
      private var detailScrPane:ScrollPane;
      
      private var contentSp:UISprite = new UISprite();
      
      private var confirmBtn:Button;
      
      public function WantedDetailComp(param1:Object)
      {
         super(330,300);
         setTitleImageData(AssetManager.getImgData("wantedModuleTip"),-20);
         var _loc2_:UISkin = UIManager.getUISkin("wantedModuleBg");
         _loc2_.width = 315;
         _loc2_.height = 230;
         _loc2_.y = 30;
         _loc2_.x = 8;
         addChild(_loc2_);
         this.detailScrPane = new ScrollPane(320,190);
         this.detailScrPane.x = 0;
         this.detailScrPane.y = 60;
         this.detailScrPane.addToPane(this.contentSp);
         addChild(this.detailScrPane);
         this.init(param1);
      }
      
      private function init(param1:Object) : void
      {
         var _loc2_:UISkin = null;
         var _loc8_:DetailLb = null;
         this.nameLb = new Label(Globalization.getString("wantedModule.15"),TextFormatLib.format_0xEBCE82_12px_center);
         this.nameLb.y = 38;
         this.nameLb.x = 30;
         addChild(this.nameLb);
         _loc2_ = UIManager.getUISkin("split_vertical");
         _loc2_.height = 20;
         _loc2_.x = this.nameLb.x + 95;
         _loc2_.y = this.nameLb.y - 3;
         addChild(_loc2_);
         this.valueLb = new Label(Globalization.getString("wantedModule.16"),TextFormatLib.format_0xEBCE82_12px_center);
         this.valueLb.y = this.nameLb.y;
         this.valueLb.x = this.nameLb.x + 100 - 3;
         addChild(this.valueLb);
         _loc2_ = UIManager.getUISkin("split_vertical");
         _loc2_.height = 20;
         _loc2_.x = this.valueLb.x + 60 + 3;
         _loc2_.y = this.nameLb.y - 3;
         addChild(_loc2_);
         this.maxLb = new Label(Globalization.getString("wantedModule.17"),TextFormatLib.format_0xEBCE82_12px_center);
         this.maxLb.y = this.nameLb.y;
         this.maxLb.x = this.valueLb.x + 67;
         addChild(this.maxLb);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),TextFormatLib.format_0xffb932_12px,70);
         this.confirmBtn.x = 130;
         this.confirmBtn.y = 260;
         addChild(this.confirmBtn);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
         var _loc3_:int = this.getAciTimeId(XmlManager.wantedActXml);
         var _loc4_:XML = XmlManager.wantedActXml.bounty[_loc3_];
         var _loc5_:String = _loc4_.@effectaction;
         var _loc6_:Array = _loc5_.split(",");
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc8_ = new DetailLb();
            _loc8_.x = 10;
            _loc8_.y = _loc7_ * 23;
            this.contentSp.addChild(_loc8_);
            _loc8_.updataDetailLb(int(_loc6_[_loc7_]),param1);
            _loc7_++;
         }
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime)));
            _loc6_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime)));
            _loc7_ = Number(TimeManager.getInstance().getTime());
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         this.confirmBtn.removeEventListener(MouseEvent.CLICK,this.confirmHandler);
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function get posHeight() : Number
      {
         return 300;
      }
      
      override public function get posWidth() : Number
      {
         return 330;
      }
   }
}

