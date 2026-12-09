package townteamfight.compent
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TownTeamUserItem extends ItemRender
   {
      
      private static const headPointDic:Object = {
         11002:new Point(0,2),
         11001:new Point(-11,11),
         11003:new Point(0,5),
         11006:new Point(0,5),
         11005:new Point(0,7),
         11004:new Point(0,6)
      };
      
      private var iconParent:Sprite;
      
      private var label1:Label;
      
      private var label2:Label;
      
      private var label3:Label;
      
      private var label4:Label;
      
      private var label5:Label;
      
      private var label6:Label;
      
      private var btnKick:Button;
      
      private var bg:DisplayObject;
      
      public function TownTeamUserItem()
      {
         super();
         this.bg = addChild(UIManager.getUISkin("TownTeamFightIcon2"));
         this.iconParent = addChild(new Sprite()) as Sprite;
         this.iconParent.x = 12;
         this.iconParent.y = -30;
         this.label1 = addChild(new Label("",TextFormatLib.format_0xFFB932_14px)) as Label;
         this.label1.x = 85;
         this.label1.y = 3;
         this.label2 = addChild(new Label("",TextFormatLib.format_0xFFB932_14px)) as Label;
         this.label2.x = 140;
         this.label2.y = 3;
         this.label3 = addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this.label6 = addChild(new Label(Globalization.getString("townteamfight.8"),TextFormatLib.format_0xFFB932_12px)) as Label;
         this.label6.x = 100;
         this.label3.x = this.label6.x + 46;
         this.label3.y = this.label6.y = 38;
         this.label4 = addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this.label5 = addChild(new Label(Globalization.getString("townteamfight.9"),TextFormatLib.format_0xFFB932_12px)) as Label;
         this.label5.x = 88;
         this.label4.x = this.label5.x + 58;
         this.label4.y = this.label5.y = 22;
         this.btnKick = addChild(new Button("",null,13,UIManager.getMultiUISkin("btn_del"))) as Button;
         this.btnKick.x = 190;
         this.btnKick.y = 20;
         this.btnKick.visible = false;
         this.btnKick.addEventListener(MouseEvent.CLICK,this.onKick);
      }
      
      protected function onKick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_TEAM_FIGHT_KICK,{"uid":this.data.uid});
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var imgUrl:String = null;
         var p:Point = null;
         var headerImg:Icon = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         imgUrl = XmlManager.roleConf.role.(@htid == data.htid)[0].@icon;
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         p = headPointDic[data.htid];
         headerImg = new Icon();
         headerImg.setData(UrlManager.getUserHeadUrl(imgUrl));
         this.iconParent.addChild(headerImg);
         this.iconParent.x = 12 + p.x;
         this.iconParent.y = -30 + p.y;
         this.label1.text = data.level;
         this.label2.text = data.uname;
         this.label3.text = data.energy;
         this.label4.text = data.fightNum;
      }
   }
}

