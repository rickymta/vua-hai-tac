package union.view
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import union.view.component.InfoBG;
   import util.Globalization;
   
   public class UnionTitle extends Sprite
   {
      
      public var unionNameTF:Label;
      
      private var unionLeader:Label;
      
      private var worldRank:Label;
      
      private var groupRank:Label;
      
      private var lvl:Label;
      
      private var slogan:Label;
      
      private var member:Label;
      
      private var group:Label;
      
      private var bitmap:Bitmap;
      
      public var unionName:String;
      
      private var url:String;
      
      private var textEvent:TextEvent;
      
      private var pid:String;
      
      private var ulName:String;
      
      public function UnionTitle(param1:Boolean = false)
      {
         var _loc15_:Label = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.width = 315;
         _loc2_.height = 150;
         _loc2_.x = 10;
         _loc2_.y = 8;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("icon_bg");
         _loc3_.x = 30;
         _loc3_.y = 18;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg");
         _loc4_.x = 105;
         _loc4_.y = 18;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.gonghuimingcheng,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 130;
         _loc5_.y = 18;
         this.addChild(_loc5_);
         this.unionNameTF = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.unionNameTF.x = 185;
         this.unionNameTF.y = 18;
         this.unionNameTF.width = 120;
         this.addChild(this.unionNameTF);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg");
         _loc6_.x = 105;
         _loc6_.y = 41;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.huizhangmingcheng,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 130;
         _loc7_.y = 41;
         this.addChild(_loc7_);
         this.unionLeader = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.unionLeader.x = 185;
         this.unionLeader.y = 41;
         this.unionLeader.width = 120;
         this.unionLeader.addEventListener(TextEvent.LINK,this.onLinkHandler);
         this.addChild(this.unionLeader);
         var _loc8_:UISkin = UIManager.getUISkin("text_bg");
         _loc8_.x = 105;
         _loc8_.y = 64;
         addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.shijiepaiming,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 130;
         _loc9_.y = 64;
         this.addChild(_loc9_);
         this.worldRank = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.worldRank.x = 185;
         this.worldRank.y = 64;
         this.worldRank.width = 120;
         this.addChild(this.worldRank);
         var _loc10_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc10_.x = 20;
         _loc10_.y = 100;
         _loc10_.width = 130;
         _loc10_.height = 18;
         addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.gonghuidengji,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc11_.x = 30;
         _loc11_.y = 100;
         this.addChild(_loc11_);
         this.lvl = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.lvl.x = 80;
         this.lvl.y = 100;
         this.lvl.width = 60;
         this.addChild(this.lvl);
         var _loc12_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc12_.x = 170;
         _loc12_.y = 100;
         _loc12_.width = 130;
         _loc12_.height = 18;
         addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.gonghuirenshu,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc13_.x = 180;
         _loc13_.y = 100;
         this.addChild(_loc13_);
         this.member = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.member.x = 230;
         this.member.y = 100;
         this.member.width = 60;
         this.addChild(this.member);
         var _loc14_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc14_.x = 20;
         _loc14_.y = 120;
         _loc14_.width = 130;
         _loc14_.height = 18;
         addChild(_loc14_);
         if(!param1)
         {
            _loc15_ = new Label(Globalization.suoshuzhenyin,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
            this.group = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         }
         else
         {
            _loc15_ = new Label(Globalization.gonghuijifen,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
            this.group = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         }
         _loc15_.x = 30;
         _loc15_.y = 120;
         this.addChild(_loc15_);
         this.group.x = 80;
         this.group.y = 120;
         this.group.width = 60;
         this.addChild(this.group);
         var _loc16_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc16_.x = 170;
         _loc16_.y = 120;
         _loc16_.width = 130;
         _loc16_.height = 18;
         addChild(_loc16_);
         var _loc17_:Label = new Label(Globalization.zhenyingpaiming,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc17_.x = 180;
         _loc17_.y = 120;
         this.addChild(_loc17_);
         this.groupRank = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.groupRank.x = 230;
         this.groupRank.y = 120;
         this.groupRank.width = 60;
         this.addChild(this.groupRank);
         var _loc18_:InfoBG = new InfoBG();
         if(!param1)
         {
            _loc18_.setTitle(Globalization.gonghuixuanyan);
         }
         else
         {
            _loc18_.setTitle(Globalization.gonghuigonggao);
         }
         _loc18_.setBGSize(320,150);
         _loc18_.x = 340;
         _loc18_.y = 8;
         this.addChild(_loc18_);
         this.slogan = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.slogan.x = 350;
         this.slogan.y = 40;
         this.slogan.wordWrap = true;
         this.slogan.width = 300;
         this.slogan.height = 60;
         this.addChild(this.slogan);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(this.textEvent != null && int(this.pid) != MainData.getInstance().userData.uid)
         {
            UserBaseInfoGroup.instance.addUserBaseInfo(int(this.pid),this.ulName);
            _loc2_ = this.localToGlobal(new Point(this.mouseX,this.mouseY));
            MenuInfo.show(_loc2_.x,_loc2_.y,int(this.pid),[MenuInfo.SHOWINFO,MenuInfo.ADDFRIEND,MenuInfo.CHAT_PRIVATE,MenuInfo.SHIELD]);
         }
         this.textEvent = null;
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         this.textEvent = param1;
         param1.stopPropagation();
      }
      
      private function onLoadComplete() : void
      {
         if(this.bitmap != null)
         {
            this.bitmap.parent.removeChild(this.bitmap);
         }
         this.bitmap = Core.dataLib.getImg(this.url);
         this.bitmap.x = 30;
         this.bitmap.y = 17;
         addChild(this.bitmap);
      }
      
      public function setUnionInfo(param1:String, param2:String, param3:String, param4:String, param5:String, param6:String, param7:String, param8:String, param9:String, param10:String) : void
      {
         this.unionName = param2;
         this.unionNameTF.htmlText = param2;
         this.pid = param1;
         this.ulName = param3;
         this.unionLeader.htmlText = "<u><a href=\'event:" + param1 + "\'>" + param3 + "</a></u>";
         this.worldRank.htmlText = param4;
         this.groupRank.htmlText = param5;
         this.lvl.htmlText = param6;
         this.slogan.text = param7 || "";
         this.member.htmlText = param8;
         this.group.htmlText = param9;
         this.url = param10;
         Core.dataLib.load([param10],this.onLoadComplete);
      }
      
      public function setSlogan(param1:String) : void
      {
         this.slogan.text = param1;
      }
      
      public function setMemberNum(param1:String) : void
      {
         this.member.htmlText = param1;
      }
   }
}

