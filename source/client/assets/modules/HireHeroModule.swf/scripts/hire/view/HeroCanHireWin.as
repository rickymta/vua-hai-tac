package hire.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.view.comp.HireCanHeroShowItem;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class HeroCanHireWin extends PopUpWindow
   {
      
      public static const NAME:String = "HeroCanHireWin";
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var viewBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 4;
      
      private var sendHeroBtn:Button;
      
      private var sendHeroHid:int;
      
      private var costType:int;
      
      private var costNum:int;
      
      private var guildTimeDay:int;
      
      private var haveHeroArr:Array = [];
      
      public function HeroCanHireWin(param1:int, param2:int, param3:Array)
      {
         super(460,420 - 35);
         this.haveHeroArr = param3;
         setTitleImageData(UIManager.getUISkin("HireSendHeroTitle").bitmapData,-25);
         this.initComp();
         this.costType = param1;
         this.costNum = param2;
      }
      
      private function initComp() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 10;
         _loc1_.y = 40;
         _loc1_.width = 435;
         _loc1_.height = 295;
         addChild(_loc1_);
         this.scrollPane = new ScrollPane(430,250);
         this.scrollPane.x = 0;
         this.scrollPane.y = 55;
         addChild(this.scrollPane);
         var _loc2_:Sprite = new Sprite();
         _loc2_.x = 20;
         _loc2_.y = 5;
         this.scrollPane.addToPane(_loc2_);
         this.viewBox = new UIBox();
         this.viewBox.x = 0;
         this.viewBox.y = 3;
         this.viewBox.lineSpace = 15;
         this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         this.viewBox.rowSpace = 4;
         _loc2_.addChild(this.viewBox);
         this.sendHeroBtn = new Button(Globalization.getString("hireHero.21"),TextFormatLib.format_0xffed89_12px,70,UIManager.getMultiUISkin("button_big"));
         this.sendHeroBtn.x = 220 - 25;
         this.sendHeroBtn.y = 360 + 15 - 35;
         addChild(this.sendHeroBtn);
         this.sendHeroBtn.addEventListener(MouseEvent.CLICK,this.sendHeroHandler);
         this.guildTimeDay = XmlManager.mountain_challengeXml.children().attribute("returnTime");
      }
      
      private function sendHeroHandler(param1:MouseEvent) : void
      {
         var jionTime:Number;
         var nowTime:Number;
         var lastTime:Number;
         var day:Number;
         var curIndex:int;
         var okFun:Function;
         var txt:String = null;
         var e:MouseEvent = param1;
         if(MainData.getInstance().guildData.guild_id == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.22"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         jionTime = Number(MainData.getInstance().guildData.join_guild_time);
         nowTime = Number(TimeManager.getInstance().getTime());
         lastTime = 1000 * 60 * 60 * 24 * this.guildTimeDay;
         day = nowTime - jionTime;
         if(day < lastTime)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("hireHero.20"),this.guildTimeDay),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         curIndex = this.haveHeroArr.indexOf(this.sendHeroHid);
         if(curIndex != -1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.23"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.sendHeroHid == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.24"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.costNum == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_SELECT_HIRE_HERO_HID,{
               "sendid":this.sendHeroHid,
               "type":this.costType,
               "num":this.costNum
            });
         }
         else
         {
            okFun = function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.TO_SELECT_HIRE_HERO_HID,{
                  "sendid":sendHeroHid,
                  "type":costType,
                  "num":costNum
               });
            };
            txt = "";
            if(this.costType == 0)
            {
               txt = StringUtil.substitute(Globalization.getString("hireHero.25"),this.costNum,Globalization.getString("Gl.44"));
            }
            else
            {
               txt = StringUtil.substitute(Globalization.getString("hireHero.25"),this.costNum,Globalization.getString("Gl.43"));
            }
            PopUpCenter.confirmWin(txt,okFun,null,0,true);
         }
      }
      
      public function initShowItem(param1:Array) : void
      {
         var _loc3_:HeroDetailData = null;
         var _loc4_:Object = null;
         var _loc5_:HireCanHeroShowItem = null;
         var _loc6_:int = 0;
         while(this.viewBox.numChildren)
         {
            this.viewBox.removeChildAt(0);
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_] as HeroDetailData;
            _loc4_ = new Object();
            _loc4_.name = _loc3_.name;
            _loc4_.nameColor = _loc3_.nameColor;
            _loc4_.lv = _loc3_.level;
            _loc4_.htid = _loc3_.htid;
            _loc4_.hid = _loc3_.hid;
            _loc5_ = new HireCanHeroShowItem();
            _loc5_.setInfo(_loc4_);
            _loc6_ = this.haveHeroArr.indexOf(_loc4_.hid);
            if(_loc6_ != -1)
            {
               _loc5_.openLb.text = Globalization.getString("hireHero.57");
               _loc5_.openLb.x = 34 - 8;
               _loc5_.openLb.textColor = 16711680;
            }
            else
            {
               _loc5_.openLb.text = Globalization.getString("hireHero.56");
               _loc5_.openLb.x = 34;
               _loc5_.openLb.textColor = 65280;
            }
            _loc5_.addEventListener(MouseEvent.CLICK,this.selectHeroHandler);
            _loc5_.addEventListener(MouseEvent.MOUSE_OVER,this.overHandler);
            _loc5_.addEventListener(MouseEvent.MOUSE_OUT,this.outHandler);
            this.viewBox.addChild(_loc5_);
            this.viewBox.refresh();
            _loc2_++;
         }
      }
      
      private function selectHeroHandler(param1:MouseEvent) : void
      {
         this.removeSelectBg();
         var _loc2_:HireCanHeroShowItem = param1.currentTarget as HireCanHeroShowItem;
         this.sendHeroHid = _loc2_.hid;
         _loc2_.selectBg.visible = true;
      }
      
      private function removeSelectBg() : void
      {
         var _loc2_:HireCanHeroShowItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.viewBox.numChildren)
         {
            _loc2_ = this.viewBox.getChildAt(_loc1_) as HireCanHeroShowItem;
            _loc2_.selectBg.visible = false;
            _loc1_++;
         }
      }
      
      private function overHandler(param1:MouseEvent) : void
      {
         var _loc2_:HireCanHeroShowItem = param1.currentTarget as HireCanHeroShowItem;
         _loc2_.overBg.visible = true;
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         var _loc2_:HireCanHeroShowItem = param1.currentTarget as HireCanHeroShowItem;
         _loc2_.overBg.visible = false;
      }
   }
}

