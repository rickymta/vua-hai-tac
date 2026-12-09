package attackongeneralsteammodule.mvc.view.components
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class RankPane extends UISprite
   {
      
      public var btn_page:PageNavigator;
      
      public var cur_rank:Label;
      
      public var rank_Award:Label;
      
      public var rank_time:Label;
      
      public var btn_update:Button;
      
      public var btn_Rank:Button;
      
      public var sp:UISprite;
      
      public function RankPane()
      {
         var _loc1_:UISkin = null;
         super();
         this.sp = new UISprite();
         addChild(this.sp);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.x = 3;
         _loc1_.y = 30;
         _loc1_.width = 220;
         addChild(_loc1_);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 57;
         this.btn_page.y = 254;
         addChild(this.btn_page);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.x = 3;
         _loc1_.y = 296;
         _loc1_.width = 220;
         addChild(_loc1_);
         this.cur_rank = new Label("",TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.cur_rank.x = 20;
         this.cur_rank.y = 300;
         addChild(this.cur_rank);
         this.rank_Award = new Label("",TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.rank_Award.x = 20;
         this.rank_Award.y = 320;
         addChild(this.rank_Award);
         this.rank_time = new Label("",TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.rank_time.x = 20;
         this.rank_time.y = 340;
         addChild(this.rank_time);
         this.btn_update = new Button(Globalization.getString("rankAttack.6"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("button_big"));
         this.btn_update.x = 20;
         this.btn_update.y = 370;
         this.btn_update.name = "updateRank";
         addChild(this.btn_update);
         this.btn_Rank = new Button(Globalization.getString("rankAttack.7"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("button_big"));
         this.btn_Rank.x = 110;
         this.btn_Rank.y = 370;
         this.btn_Rank.name = "rank_Award";
         addChild(this.btn_Rank);
      }
      
      public static function timeStringToArray(param1:String) : Array
      {
         var _loc2_:String = param1.substring(0,2);
         var _loc3_:String = param1.substring(2,4);
         var _loc4_:String = param1.substring(4,6);
         return [_loc2_,_loc3_,_loc4_];
      }
      
      public function setData(param1:Object) : void
      {
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:int = 0;
         var _loc12_:RankItem = null;
         if(param1)
         {
            this.btn_page.init(this.btn_page.currentPage,Math.ceil(param1.count / 10));
         }
         else
         {
            this.btn_page.init(this.btn_page.currentPage,1);
         }
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         if(param1)
         {
            this.cur_rank.htmlText = StringUtil.substitute(Globalization.getString("rankAttack.8"),param1.myData.rank);
            this.rank_Award.htmlText = StringUtil.substitute(Globalization.getString("rankAttack.9"),param1.myData.point);
         }
         else
         {
            this.cur_rank.htmlText = StringUtil.substitute(Globalization.getString("rankAttack.8"),0);
            this.rank_Award.htmlText = StringUtil.substitute(Globalization.getString("rankAttack.9"),0);
         }
         var _loc2_:Object = param1 && param1.data;
         var _loc3_:XML = XmlManager.getXml("boatBattle").children()[0];
         var _loc4_:String = _loc3_.@rankingTime;
         var _loc5_:Array = _loc4_.split("|");
         var _loc6_:Array = timeStringToArray(_loc5_[1]);
         var _loc7_:Array = timeStringToArray(_loc5_[2]);
         this.rank_time.text = StringUtil.substitute(Globalization.getString("rankAttack.10"),ActivityManager.getDayStr(_loc5_[0]),_loc6_[0],_loc6_[1],_loc7_[0],_loc7_[1]);
         if(TimeManager.getInstance().getDay() == int(_loc5_[0]))
         {
            if(TimeManager.getInstance().getHour() == int(_loc6_[0]))
            {
               if(TimeManager.getInstance().getMinutes() < int(_loc6_[1]))
               {
                  this.rank_time.text = StringUtil.substitute(Globalization.getString("rankAttack.11"),_loc7_[0],_loc7_[1]);
               }
            }
         }
         var _loc8_:Array = [];
         for(_loc9_ in _loc2_)
         {
            _loc8_.push(_loc2_[_loc9_]);
         }
         _loc10_ = _loc8_.sort(this.setRank);
         _loc11_ = 0;
         while(_loc11_ < _loc10_.length)
         {
            _loc12_ = new RankItem();
            _loc12_.x = 10;
            _loc12_.y = 20 * _loc11_ + 30;
            _loc12_.setData(_loc10_[_loc11_],this.btn_page.currentPage);
            this.sp.addChild(_loc12_);
            _loc11_++;
         }
      }
      
      public function setRank(param1:Object, param2:Object) : Number
      {
         var _loc3_:int = int(param1.rank);
         var _loc4_:int = int(param2.rank);
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
   }
}

