package servicechallengeworship.view
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import servicechallengeworship.util.AwardLookComp;
   import servicechallengeworship.util.ChampLookComp;
   import util.Globalization;
   
   public class LookChampWin extends PopUpWindow
   {
      
      public static const NAME:String = "LookChampWin";
      
      private var tabBar:TabPane;
      
      private var champCom:ChampLookComp;
      
      private var awardCom:AwardLookComp;
      
      private var groupCompBg:UISkin;
      
      private var littleBg:UISkin;
      
      public function LookChampWin()
      {
         super(500,520);
         setTitleImageData(UIManager.getUISkin("champFightTitle").bitmapData,-10);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 3 + 30;
         _loc1_.x = 12;
         addChild(_loc1_);
         this.tabBar = new TabPane([Globalization.getString("peeknessFight.15"),Globalization.getString("peeknessFight.16")],0,66,20,198);
         this.tabBar.x = 15;
         this.tabBar.y = 20 + 30;
         addChild(this.tabBar);
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.tabBarHandler);
         this.groupCompBg = UIManager.getUISkin("group_bg");
         this.groupCompBg.width = 480;
         this.groupCompBg.height = 340;
         this.groupCompBg.x = 10;
         this.groupCompBg.y = 40 + 15;
         addChild(this.groupCompBg);
         this.littleBg = UIManager.getUISkin("group_bg");
         this.littleBg.width = 480;
         this.littleBg.height = 100;
         this.littleBg.x = 10;
         this.littleBg.y = 405;
         addChild(this.littleBg);
         this.champCom = new ChampLookComp();
         addChild(this.champCom);
      }
      
      private function tabBarHandler(param1:Event) : void
      {
         if(this.tabBar.selectedIndex == 0)
         {
            this.groupCompBg.height = 340;
            this.champCom.visible = true;
            this.awardCom.visible = false;
            this.littleBg.visible = true;
         }
         else if(this.tabBar.selectedIndex == 1)
         {
            this.groupCompBg.height = 420;
            this.champCom.visible = false;
            this.awardCom.visible = true;
            this.littleBg.visible = false;
         }
      }
      
      public function setChampData(param1:Object, param2:Object) : void
      {
         var _loc8_:Number = NaN;
         var _loc9_:String = null;
         var _loc3_:UISkin = UIManager.getUISkin("ServiceChallengeWorshipChampion" + param1.htid);
         this.champCom.bodySp.addChild(_loc3_);
         this.champCom.nameUic1.text = "" + param1.server_name;
         this.champCom.nameUic2.text = "" + param1.uname;
         _loc3_.x = 75;
         if(param1.htid == 11006)
         {
            _loc3_.x += 96;
         }
         else if(param1.htid == 11004)
         {
            _loc3_.x += 64;
         }
         else if(param1.htid == 11003)
         {
            _loc3_.x += 14;
         }
         else if(param1.htid == 11002)
         {
            _loc3_.x += 57;
         }
         else if(param1.htid == 11001)
         {
            _loc3_.x += 70;
         }
         _loc3_.y = 50 + 105;
         var _loc4_:int = int(param2.curDay);
         if(_loc4_ <= 0)
         {
            this.champCom.curDayLb.htmlText = Globalization.getString("peeknessFight.25");
         }
         else
         {
            this.champCom.curDayLb.htmlText = StringUtil.substitute(Globalization.getString("peeknessFight.17"),_loc4_);
         }
         this.champCom.curFightDay = _loc4_;
         var _loc5_:Array = String(XmlManager.conquest_challengeXml.children().attribute("propertyDay")).split(",");
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_.push(String(_loc5_[_loc7_]).split("|"));
            _loc7_++;
         }
         if(_loc4_ > _loc5_.length)
         {
            _loc4_ = int(_loc5_.length);
         }
         if(_loc4_ <= 0)
         {
            this.champCom.curPropLb.htmlText = StringUtil.substitute(Globalization.getString("peeknessFight.27"),"#ffc000");
            this.champCom.dayNumLb.htmlText = Globalization.getString("peeknessFight.26");
            this.champCom.fightforceLb.text = "" + param2.fightForce;
         }
         else
         {
            _loc8_ = Number(_loc6_[_loc4_ - 1][1]);
            _loc9_ = "#ffc000";
            if(_loc8_ < 0.8)
            {
               _loc9_ = "#ffc000";
            }
            else if(_loc8_ >= 0.8 && _loc8_ < 1)
            {
               _loc9_ = "#f13f53";
            }
            else if(_loc8_ >= 1 && _loc8_ < 1.2)
            {
               _loc9_ = "#f12bfd";
            }
            else if(_loc8_ >= 1.2)
            {
               _loc9_ = "#fefe0a";
            }
            this.champCom.curPropLb.htmlText = StringUtil.substitute(Globalization.getString("peeknessFight.18"),_loc9_,Math.ceil(_loc8_ * 100));
            this.champCom.dayNumLb.htmlText = StringUtil.substitute(Globalization.getString("peeknessFight.19"),param2.leftChallengeTime);
            this.champCom.fightforceLb.text = "" + Math.ceil(param2.fightForce * _loc8_);
         }
         this.champCom.isFightWin = param2.isWin;
         this.awardCom = new AwardLookComp(param2.daysToWin);
         addChild(this.awardCom);
         this.awardCom.visible = false;
         if(param2.isGetRewards)
         {
            this.awardCom.confirmBtn.text = Globalization.getString("openprize.9");
            this.awardCom.confirmBtn.enabled = false;
         }
         if(param2.daysToWin == 0)
         {
            this.awardCom.confirmBtn.enabled = false;
         }
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

