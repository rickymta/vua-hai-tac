package wanted.view
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.user.RolesManager;
   import game.data.user.UserData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RewardIconComp extends UISprite
   {
      
      public var txt_name:Label;
      
      public var txt_value:Label;
      
      public var rewardIcon:Icon;
      
      public function RewardIconComp()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("wantedIconBg");
         _loc1_.x = 6;
         _loc1_.y = 12;
         addChild(_loc1_);
         this.rewardIcon = new Icon();
         this.rewardIcon.x = 15;
         this.rewardIcon.y = 38;
         addChild(this.rewardIcon);
         this.txt_value = this.createLabel("",TextFormatLib.format_Verdana_0x000000_12px,[],42,140,80,TextFieldAutoSize.CENTER);
         this.txt_name = new Label("",TextFormatLib.format_0x000000_14px,[FilterLib.glow_0xBEA884]);
         this.txt_name.autoSize = "center";
         this.txt_name.defaultTextFormat.bold = true;
         this.txt_name.x = 8;
         this.txt_name.y = 122;
         this.txt_name.width = 122;
         addChild(this.txt_name);
      }
      
      private function createLabel(param1:String, param2:TextFormat, param3:Array, param4:int, param5:int, param6:int = 0, param7:String = "left") : Label
      {
         var _loc8_:Label = new Label(param1,param2,param3);
         _loc8_.autoSize = param7;
         _loc8_.x = param4;
         _loc8_.y = param5;
         param6 && (_loc8_.width = param6);
         addChild(_loc8_);
         return _loc8_;
      }
      
      public function setData(param1:UserData) : void
      {
         this.txt_name.text = param1.uname;
         this.txt_value.visible = false;
         this.rewardIcon.setData(UrlManager.getItemImgUrl("wantedModuleIcon/" + RolesManager.instance.getUserRewardIcon(param1.utid)));
      }
   }
}

