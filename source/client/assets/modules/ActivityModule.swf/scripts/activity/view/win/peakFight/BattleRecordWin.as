package activity.view.win.peakFight
{
   import activity.data.PeakFightGLData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BattleRecordWin extends PopUpWindow
   {
      
      public static const NAME:String = "activity.view.win.peakFight.BattleRecordWin";
      
      public static const APPLY_NORMAL:String = "normal";
      
      public static const APPLY_ADVANCE:String = "advance";
      
      public var sp:Sprite;
      
      public var outDesc:Label;
      
      public var outDesc1:Label;
      
      private var infoLabel:Label;
      
      private var box:UIBox;
      
      private var scro:ScrollPane;
      
      private const WIDTH:int = 500;
      
      private const HEIGHT:int = 380;
      
      public var state:String;
      
      public function BattleRecordWin()
      {
         super(this.WIDTH,this.HEIGHT);
         this.isLive = false;
         setTitleImageData(AssetManager.getImgData("gains"));
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.x = 10;
         _loc1_.y = 40;
         _loc1_.setSize(480,230);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc2_.x = 50;
         _loc2_.y = 282;
         _loc2_.setSize(400,50);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 70;
         _loc3_.y = 45;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 150;
         _loc4_.y = 45;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("matchRule.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 173;
         _loc5_.y = 45;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc6_.x = 234;
         _loc6_.y = 45;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("matchRule.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 268;
         _loc7_.y = 45;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc8_.x = 340;
         _loc8_.y = 45;
         addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("matchRule.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 355;
         _loc9_.y = 45;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc10_.x = 400;
         _loc10_.y = 45;
         addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("matchRule.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc11_.x = 412;
         _loc11_.y = 45;
         addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc12_.x = 450;
         _loc12_.y = 45;
         addChild(_loc12_);
         --_loc4_.x;
         _loc13_.y = _loc4_.y + _loc4_.height + 1;
         _loc13_.height = 196;
         addChild(_loc13_);
         --_loc6_.x;
         _loc14_.y = _loc6_.y + _loc6_.height + 1;
         _loc14_.height = 196;
         addChild(_loc14_);
         --_loc8_.x;
         _loc15_.y = _loc13_.y;
         _loc15_.height = 196;
         addChild(_loc15_);
         --_loc10_.x;
         _loc16_.y = _loc15_.y;
         _loc16_.height = 196;
         addChild(_loc16_);
         --_loc12_.x;
         _loc17_.y = _loc16_.y;
         _loc17_.height = 196;
         addChild(_loc17_);
         this.scro = new ScrollPane(480,196);
         this.scro.x = 13;
         this.scro.y = 70;
         addChild(this.scro);
         this.sp = new Sprite();
         this.sp.x = -15;
         this.sp.y = -10;
         this.scro.addToPane(this.sp);
         this.outDesc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.outDesc.x = 160;
         this.outDesc.y = 290;
         addChild(this.outDesc);
         this.outDesc1 = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.outDesc1.x = 155;
         this.outDesc1.y = 305;
         addChild(this.outDesc1);
         this.infoLabel = new Label(PeakFightGLData.select_info,TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.infoLabel.x = (this.width - this.infoLabel.width) / 2;
         this.infoLabel.y = 300;
         addChild(this.infoLabel);
         this.box = new UIBox();
         this.box.lineMaxChildrenNumber = 1;
         this.box.lineSpace = 8;
         this.box.y = 16;
         this.box.x = 2;
         this.sp.addChild(this.box);
         var _loc18_:Button = new Button(Globalization.getString("matchRule.12"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc18_.x = 200;
         _loc18_.y = 338;
         addChild(_loc18_);
         _loc18_.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:ReplayItem = null;
         var _loc5_:UISkin = null;
         super.show(param1);
         if(this.state == BattleRecordWin.APPLY_ADVANCE)
         {
            _loc5_ = UIManager.getUISkin("peakFight_advanceInfo");
            addChild(_loc5_);
            _loc5_.x = (this.WIDTH - _loc5_.width) / 2;
            _loc5_.y = (this.HEIGHT - _loc5_.height) / 2;
            return;
         }
         if(!param1)
         {
            return;
         }
         if(param1.length == 0)
         {
            return;
         }
         this.box.clearAllChild(this.box);
         var _loc2_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new ReplayItem();
            _loc3_.w_split = 451;
            _loc3_.setData(param1[_loc4_],_loc4_);
            this.box.addChild(_loc3_);
            _loc4_++;
         }
         this.box.refresh();
      }
      
      override public function get posHeight() : Number
      {
         return this.HEIGHT;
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

import flash.display.Sprite;
import flash.events.TextEvent;
import game.manager.UIManager;
import game.mvc.AppFacade;
import game.mvc.NoticeConst;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;
import mx.utils.StringUtil;
import util.Globalization;
import util.createLabel;

class ReplayItem extends Sprite
{
   
   private var txt_name:Label;
   
   private var _replay:String;
   
   public var txt_see:Label;
   
   private var txt_battleNum:Label;
   
   private var txt_serName:Label;
   
   private var txt_fightUsername:Label;
   
   private var txt_score:Label;
   
   public var w_split:int;
   
   public function ReplayItem()
   {
      super();
      this.txt_see = createLabel("",414,-2,0,this,"left",TextFormatLib.format_0xFFB932_12px);
      this.txt_see.addEventListener(TextEvent.LINK,this.onLinkHandler);
   }
   
   public function setData(param1:Object, param2:int = 0) : void
   {
      this._replay = param1.brid;
      this.txt_battleNum = createLabel("",16,0,115,this,"left",TextFormatLib.format_0xFFB932_12px);
      this.txt_serName = createLabel("",155,0,80,this,"center",TextFormatLib.format_0xFFB932_12px);
      this.txt_fightUsername = createLabel("",247,0,70,this,"center",TextFormatLib.format_0xFFB932_12px);
      this.txt_score = createLabel("",365,0,0,this,"center");
      this.txt_battleNum.text = StringUtil.substitute(Globalization.getString("peakFightRank.9"),param2 + 1);
      var _loc3_:String = param1["uname" + param1.win];
      var _loc4_:int = int(param1["myself"]);
      var _loc5_:int = _loc4_ == 1 ? 2 : 1;
      var _loc6_:String = param1["uname" + _loc4_];
      this.txt_fightUsername.text = param1["uname" + _loc5_];
      this.txt_serName.text = _loc6_ != param1.uname1 ? param1["servername1"] : param1["servername2"];
      if(_loc6_ == _loc3_)
      {
         this.txt_score.text = "1:0";
         this.txt_see.htmlText = "<a href=\'event:replay\'><b><u>" + Globalization.getString("ServiceChallenge.18") + "</u></b></a>";
      }
      else
      {
         this.txt_score.text = "0:1";
         this.txt_see.htmlText = "<a href=\'event:replay\'><b><u>" + Globalization.getString("matchRule.34") + "</u></b></a>";
      }
      var _loc7_:UISkin = UIManager.getUISkin("splite_small_hor");
      _loc7_.y = 18;
      _loc7_.width = this.w_split;
      addChild(_loc7_);
      addChild(this.txt_battleNum);
      addChild(this.txt_fightUsername);
      addChild(this.txt_score);
   }
   
   private function onLinkHandler(param1:TextEvent) : void
   {
      AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,this._replay);
   }
}
