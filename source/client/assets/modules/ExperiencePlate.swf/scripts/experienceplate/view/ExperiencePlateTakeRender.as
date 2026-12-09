package experienceplate.view
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExperiencePlateTakeRender extends ItemRender
   {
      
      private static const colors:Array = [new TextFormat("宋体",14,49407),new TextFormat("宋体",14,16768512),new TextFormat("宋体",14,16711680),new TextFormat("宋体",14,15011017)];
      
      private static const colorStrs:Array = ["#00c0ff","#ffde00","#ff0000","#e50cc9"];
      
      private var btn:Button;
      
      private var freeLabel:Label;
      
      private var goldLabel:Label;
      
      private var goldIcon:UISkin;
      
      private var expLabel:Label;
      
      private var index:int = -1;
      
      private var times:int;
      
      private var base:int;
      
      public function ExperiencePlateTakeRender()
      {
         var _loc1_:DisplayObject = null;
         super();
         addChild(_loc1_ = UIManager.getUISkin("ExperiencePlateTakeItemBg"));
         _loc1_.x = 4;
         addChild(this.expLabel = new Label());
         this.expLabel.x = 54;
         this.expLabel.y = 20;
         this.expLabel.autoSize = TextFieldAutoSize.CENTER;
         addChild(_loc1_ = UIManager.getUISkin("line2"));
         _loc1_.x = 10;
         _loc1_.y = 42;
         (_loc1_ as UISkin).setSize(98,2);
         addChild(this.freeLabel = new Label(Globalization.getString("Strengthen.81"),TextFormatLib.format_0xffb932_12px));
         this.freeLabel.x = 43;
         this.freeLabel.y = 48;
         this.freeLabel.visible = false;
         addChild(this.goldLabel = new Label("",TextFormatLib.format_0xffb932_12px));
         this.goldLabel.x = 49;
         this.goldLabel.y = 48;
         this.goldLabel.visible = false;
         addChild(this.goldIcon = UIManager.getUISkin("gold"));
         this.goldIcon.x = 30;
         this.goldIcon.y = 50;
         this.goldIcon.visible = false;
         addChild(this.btn = new Button("",TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu")));
         this.btn.x = 28;
         this.btn.y = 95;
         this.btn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(this.index < 0)
         {
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.EXPERIENCE_PLATE_DO_TAKE,this.index);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         this.index = param1.index;
         this.times = this.index + 1;
         this.base = param1.base;
         var _loc3_:String = XmlManager.roulette.elements()[0].@timesGold.toString();
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:int = int(_loc4_[this.index].split("|")[1]);
         this.expLabel.defaultTextFormat = colors[this.index];
         this.expLabel.htmlText = StringUtil.substitute(Globalization.getString("experienceplate.26"),StringUtil.substitute(Globalization.getString("user.36"),int(this.base * this.times / 10000)),colorStrs[this.index]);
         if(this.index == 0)
         {
            this.freeLabel.visible = true;
            this.goldLabel.visible = false;
            this.goldIcon.visible = false;
         }
         else
         {
            this.freeLabel.visible = false;
            this.goldLabel.visible = true;
            this.goldIcon.visible = true;
            this.goldLabel.text = String(_loc5_);
         }
         this.btn.htmlText = StringUtil.substitute(Globalization.getString("experienceplate.27"),this.times,colorStrs[this.index]);
      }
   }
}

