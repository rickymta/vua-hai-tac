package teamguildchallenge.view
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
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class UserListItem extends ItemRender
   {
      
      private static const headPointDic:Object = {
         11002:new Point(0,4),
         11001:new Point(-13,11),
         11003:new Point(1,6),
         11006:new Point(-1,7),
         11005:new Point(0,8),
         11004:new Point(0,8)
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
      
      private var fightScore:Sprite;
      
      public function UserListItem()
      {
         super();
         this.bg = addChild(UIManager.getUISkin("TeamChallengeIcon5"));
         this.bg.x = -5;
         this.bg.y = -25;
         this.bg = addChild(UIManager.getUISkin("blood"));
         this.bg.y = -20;
         this.bg = addChild(UIManager.getUISkin("TeamChallengeIcon6"));
         this.bg.x = 100;
         this.bg.y = 20;
         addChild(this.fightScore = new Sprite()) as Sprite;
         this.fightScore.x = this.bg.x + 50;
         this.fightScore.y = this.bg.y + 7;
         this.iconParent = addChild(new Sprite()) as Sprite;
         this.iconParent.x = 32;
         this.iconParent.y = -30;
         this.label1 = addChild(new Label("",TextFormatLib.format_0xFFB932_14px)) as Label;
         this.label1.x = 85;
         this.label1.y = -13;
         this.label2 = addChild(new Label("",TextFormatLib.format_0xFFB932_14px)) as Label;
         this.label2.x = 140;
         this.label2.y = -13;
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
         var xml:XML = null;
         var imgUrl:String = null;
         var p:Point = null;
         var headerImg:Icon = null;
         var score:int = 0;
         var scoreStr:String = null;
         var len:int = 0;
         var temp:UISkin = null;
         var currentX:int = 0;
         var i:int = 0;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         xml = XmlManager.roleConf.role.(@id == data.utid)[0];
         imgUrl = xml.@icon;
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         p = headPointDic[int(xml.@htid)];
         headerImg = new Icon();
         headerImg.setData(UrlManager.getUserHeadUrl(imgUrl));
         this.iconParent.addChild(headerImg);
         this.iconParent.x = 18 + p.x;
         this.iconParent.y = -28 + p.y;
         while(this.fightScore.numChildren != 0)
         {
            this.fightScore.removeChildAt(0);
         }
         score = int(data.fight_force);
         scoreStr = score.toString();
         len = scoreStr.length;
         currentX = 0;
         i = 0;
         while(i < len)
         {
            this.fightScore.addChild(temp = UIManager.getUISkin("num_" + scoreStr.charAt(i)));
            temp.x = currentX;
            currentX += (temp as UISkin).width;
            i++;
         }
         this.label1.text = data.level;
         this.label2.text = data.uname;
      }
   }
}

