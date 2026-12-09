package devilfruittreemodule.mvc.view.components
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UpdateDonate extends UISprite
   {
      
      public var bg:UISkin;
      
      public var scro:ScrollPane;
      
      public var sp:UISprite;
      
      public var txtMsg:Label;
      
      public var arrData:Array = [];
      
      public function UpdateDonate()
      {
         super();
         this.sp = new UISprite();
         this.addChild(this.sp);
         this.bg = UIManager.getUISkin("black_bg2");
         this.bg.setSize(248,222);
         this.bg.y = 15;
         this.sp.addChild(this.bg);
         var _loc1_:UISkin = UIManager.getUISkin("donateTxtBg");
         _loc1_.setSize(230,220);
         _loc1_.x = 8;
         _loc1_.y = 5;
         this.sp.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("devilFruit.1"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc2_.x = 93;
         _loc2_.y = 7;
         this.sp.addChild(_loc2_);
         this.scro = new ScrollPane(216,174);
         this.scro.x = 17;
         this.scro.y = 35;
         this.sp.addChild(this.scro);
         var _loc3_:TextFormat = new TextFormat("Verdana",12,16759090);
         _loc3_.leading = 4;
         this.txtMsg = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         this.txtMsg.autoSize = TextFieldAutoSize.LEFT;
         this.txtMsg.wordWrap = true;
         this.txtMsg.multiline = true;
         this.txtMsg.width = 205;
         this.txtMsg.setTextFormat(_loc3_);
         this.scro.addToPane(this.txtMsg);
      }
      
      public function setData(param1:Array) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         this.txtMsg.htmlText = "";
         var _loc2_:String = MainData.getInstance().userData.uname;
         if(param1.length == 0 || param1 == null)
         {
            return;
         }
         if(param1[0].contribute_time)
         {
            param1.sortOn("contribute_time");
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_].contribute_type == 0)
            {
               _loc5_ = StringUtil.substitute(Globalization.getString("devilFruit.2"),param1[_loc3_].uname ? param1[_loc3_].uname : _loc2_,param1[_loc3_].contribute_point);
            }
            else if(param1[_loc3_].contribute_type == 2)
            {
               _loc5_ = StringUtil.substitute(Globalization.getString("devilFruit.3"),param1[_loc3_].uname ? param1[_loc3_].uname : _loc2_,param1[_loc3_].contribute_point);
            }
            else
            {
               _loc5_ = StringUtil.substitute(Globalization.getString("devilFruit.4"),param1[_loc3_].uname ? param1[_loc3_].uname : _loc2_,param1[_loc3_].contribute_point);
            }
            this.arrData.push(_loc5_);
            _loc3_++;
         }
         for each(_loc4_ in this.arrData)
         {
            this.txtMsg.htmlText += _loc4_ + "<br/>";
         }
         this.scro.nowUpdateUI();
         this.scro.scrollTo(1);
      }
   }
}

